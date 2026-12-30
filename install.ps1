# PriorMap 설치 스크립트 (Windows PowerShell)
#
#   irm https://raw.githubusercontent.com/proton0902/PriorMap/main/install.ps1 | iex
#
# PriorMap은 Karpathy의 LLM Wiki 방식으로 논문을 위키로 정리하고, 그 위에 비교표·Pareto Frontier를 그립니다.
# 환경 변수로 미리 정할 수 있음:  $env:LLM_WIKI_EDITION = "research" (기본값)
#                                 $env:LLM_WIKI_DIR = "D:\MyWiki"
#                                 $env:LLM_WIKI_PAPERS = "D:\내 논문"         (내 논문 PDF 폴더. 그 폴더 안에 위키를 바로 만든다. PDF는 옮기거나 고치지 않음)
#                                 $env:LLM_WIKI_OBSIDIAN = "yes" | "no"       (Obsidian 설치·등록)
#                                 $env:LLM_WIKI_INSTALL_DEPS = "yes" | "no"   (Python·pypdf 자동 설치)
#                                 $env:LLM_WIKI_EXAMPLES = "yes" | "no"       (예시 자료 내려받기)
& {
$ErrorActionPreference = "Stop"
$Owner = "proton0902"; $Repo = "PriorMap"; $Branch = "main"
$Edition = $env:LLM_WIKI_EDITION
$Obsidian = $env:LLM_WIKI_OBSIDIAN
$Interactive = -not $env:LLM_WIKI_NONINTERACTIVE

function Fail($msg) { Write-Host "`n[설치 중단] $msg" -ForegroundColor Red }
function Ask($prompt, $default) {
  if (-not $Interactive) { return $default }
  try { $a = Read-Host $prompt } catch { $a = "" }
  if ([string]::IsNullOrWhiteSpace($a)) { return $default } else { return $a.Trim() }
}
# 예/아니오 질문. 환경 변수로 정해 두었으면 묻지 않고, 물어볼 수 없는 환경이면 "아니오".
function AskYes($prompt, $envValue) {
  if ($envValue) { return ($envValue -match '^(y|yes|1|true)$') }
  if (-not $Interactive) { return $false }
  return ((Ask "$prompt [Y/n]" "y") -match '^(y|yes|예|ㅇ)')
}
# 외부 프로그램을 실행하되, 경고(stderr) 때문에 설치가 멈추지 않게 한다.
function Invoke-Quiet($exe, [string[]]$argv) {
  $old = $ErrorActionPreference; $ErrorActionPreference = "Continue"
  try {
    $out = & $exe @argv 2>$null
    return [pscustomobject]@{ Ok = ($LASTEXITCODE -eq 0); Out = ($out | Out-String).Trim() }
  } catch { return [pscustomobject]@{ Ok = $false; Out = "" } }
  finally { $ErrorActionPreference = $old }
}
function Invoke-Loud($exe, [string[]]$argv) {
  $old = $ErrorActionPreference; $ErrorActionPreference = "Continue"
  try { & $exe @argv | Out-Host; return ($LASTEXITCODE -eq 0) } catch { return $false }
  finally { $ErrorActionPreference = $old }
}
function Update-PathFromRegistry {
  $m = [Environment]::GetEnvironmentVariable("Path", "Machine"); $u = [Environment]::GetEnvironmentVariable("Path", "User")
  $env:Path = (@($m, $u) | Where-Object { $_ }) -join ";"
}
# 실제로 동작하는 Python 3를 찾는다.
# Windows의 python.exe는 Microsoft Store 바로가기(App execution alias)일 수 있는데,
# 이 가짜 python은 "Python was not found"만 출력하고 실패하므로 직접 실행해 보고 판단한다.
function Find-Python {
  $res = @{ Exe = $null; Pre = @(); StoreStub = $false }
  $cands = New-Object System.Collections.ArrayList
  foreach ($n in @("python", "python3")) {
    foreach ($g in @(Get-Command $n -CommandType Application -All -ErrorAction SilentlyContinue)) { [void]$cands.Add(@{ Exe = $g.Source; Pre = @() }) }
  }
  foreach ($g in @(Get-Command py -CommandType Application -ErrorAction SilentlyContinue)) { [void]$cands.Add(@{ Exe = $g.Source; Pre = @("-3") }) }
  foreach ($f in @(Get-ChildItem "$env:LOCALAPPDATA\Programs\Python\Python3*\python.exe", "$env:ProgramFiles\Python3*\python.exe" -ErrorAction SilentlyContinue)) {
    [void]$cands.Add(@{ Exe = $f.FullName; Pre = @() })
  }
  foreach ($c in $cands) {
    $exe = $c.Exe; $pre = [string[]]$c.Pre
    $r = Invoke-Quiet $exe ($pre + @("-c", "import sys; print(sys.version_info[0])"))
    if ($r.Ok -and $r.Out -match '3$') { $res.Exe = $exe; $res.Pre = $pre; return $res }
    if ($exe -like "*\WindowsApps\*") { $res.StoreStub = $true }
  }
  return $res
}
function Find-Obsidian {
  @("$env:LOCALAPPDATA\Programs\Obsidian\Obsidian.exe", "$env:LOCALAPPDATA\Obsidian\Obsidian.exe", "$env:ProgramFiles\Obsidian\Obsidian.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
}

Write-Host "`nPriorMap 설치를 시작합니다. (논문 위키 + 비교표·Pareto Frontier)"
# 학습용(study)은 숨은 옵션으로만 남겨 둔다. 기본은 연구자용.
if (-not $Edition) { $Edition = "research" }
if ($Edition -notin @("research", "study")) { Fail "판 이름은 research 또는 study 입니다."; return }
if ($Edition -eq "study") { $Label = "학습용"; $DefaultDest = Join-Path $HOME "Study-Wiki" }
else { $Label = "연구자용"; $DefaultDest = Join-Path $HOME "PriorMap-Wiki" }
$Dest = if ($env:LLM_WIKI_DIR) { $env:LLM_WIKI_DIR } else { $DefaultDest }
# 내 논문 폴더 (연구자용). 폴더가 있으면 그 폴더 안에 위키를 바로 만든다. PDF는 복사하거나 옮기지 않는다.
$InPlace = $false
if ($Edition -eq "research") {
  # 예전 안내대로 복사를 고른 경우: 논문 폴더에 파일을 만들기 전에 멈추고 알린다
  if ($env:LLM_WIKI_PAPERS_MODE -eq "copy" -and $env:LLM_WIKI_PAPERS) { Fail "복사 방식은 없어졌습니다. 이제 논문 폴더 안에 위키를 바로 만듭니다. 그렇게 하려면 `$env:LLM_WIKI_PAPERS_MODE를 지우고 다시 실행하세요."; return }
  Write-Host "`n내 논문 폴더"
  $PapersDir = $env:LLM_WIKI_PAPERS
  if (-not $PapersDir) { $PapersDir = Ask "  반도체 회로 논문 PDF가 모여 있는 폴더가 있으면 경로를 붙여넣으세요. 그 폴더 안에 위키를 만듭니다 (없으면 그냥 Enter)" "" }
  if ($PapersDir) {
    $PapersDir = $PapersDir.Trim().Trim('"', "'")
    if (-not (Test-Path -LiteralPath $PapersDir -PathType Container)) { Fail "논문 폴더를 찾지 못했습니다: $PapersDir`n  경로를 확인하고 다시 실행하세요."; return }
    $Dest = (Resolve-Path -LiteralPath $PapersDir).ProviderPath
    $InPlace = $true
  } else { Write-Host "  [건너뜀] 새 폴더에 위키를 만듭니다. 나중에 raw/papers/에 PDF를 넣으면 됩니다." }
}
$Other = "쓸 논문 PDF만 새 폴더에 모은 뒤, 그 폴더 경로로 다시 설치하세요."
Write-Host "판: $Label"
Write-Host "설치 위치: $Dest"

if ($InPlace) {
  $Trimmed = $Dest.TrimEnd('\', '/')
  if ($Trimmed -eq "$HOME".TrimEnd('\', '/') -or $Trimmed -eq "$([IO.Path]::GetPathRoot($Dest))".TrimEnd('\', '/')) { Fail "홈 폴더나 드라이브 최상위에는 바로 만들 수 없습니다. $Other"; return }
  $Parent = Split-Path $Trimmed -Parent
  if ((Test-Path -LiteralPath (Join-Path $Dest "zotero.sqlite")) -or ($Parent -and (Test-Path -LiteralPath (Join-Path $Parent "zotero.sqlite")))) { Fail "Zotero가 관리하는 폴더에는 만들지 않습니다(Zotero 자료가 꼬일 수 있습니다). $Other"; return }
} elseif ((Test-Path $Dest) -and (Get-ChildItem -Force $Dest | Select-Object -First 1)) {
  Fail "'$Dest' 폴더가 이미 있고 비어 있지 않습니다. `$env:LLM_WIKI_DIR 로 다른 위치를 지정하세요."; return
}

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$ExampleRows = @(); $BenchRows = @()
function Read-Manifest($Path) {
  if (-not (Test-Path $Path)) { return @() }
  @([IO.File]::ReadAllLines($Path, [Text.Encoding]::UTF8) | Where-Object { $_ -and -not $_.StartsWith("#") } |
    ForEach-Object { $f = $_ -split "`t"; if ($f.Count -ge 6) { [pscustomobject]@{ Dir = $f[0]; File = $f[1]; Url = $f[2]; Title = $f[3]; Credit = $f[4]; License = $f[5] } } })
}
$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("llmwiki-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $Tmp | Out-Null
try {
  if ($env:LLM_WIKI_SRC) { $Src = $env:LLM_WIKI_SRC }
  else {
    $Zip = Join-Path $Tmp "kit.zip"
    Invoke-WebRequest -UseBasicParsing "https://codeload.github.com/$Owner/$Repo/zip/refs/heads/$Branch" -OutFile $Zip
    Expand-Archive -Path $Zip -DestinationPath $Tmp
    $Src = (Get-ChildItem -Directory $Tmp | Select-Object -First 1).FullName
  }
  $EDir = Join-Path $Src "editions\$Edition"
  if (-not (Test-Path (Join-Path $EDir "AGENTS.md"))) { Fail "템플릿 파일($Edition\AGENTS.md)을 찾지 못했습니다."; return }
  if ($InPlace) {
    $Rules = Join-Path $Dest "AGENTS.md"
    if ((Test-Path -LiteralPath (Join-Path $Dest ".agents/skills/wiki-setup")) -and (Test-Path -LiteralPath $Rules) -and ([IO.File]::ReadAllText($Rules, [Text.Encoding]::UTF8) -match "PriorMap")) {
      Fail "이 논문 폴더에는 이미 PriorMap 위키가 있습니다: $Dest`n  다시 설치할 필요 없이 이 폴더를 그대로 쓰면 됩니다."; return
    }
    # 같은 이름의 파일·폴더가 하나라도 있으면 아무것도 쓰지 않고 멈춘다
    $Clash = @(Get-ChildItem -Force $EDir | Where-Object { Test-Path -LiteralPath (Join-Path $Dest $_.Name) } | ForEach-Object { $_.Name })
    if ($Clash.Count -gt 0) { Fail "논문 폴더에 위키와 이름이 같은 것이 이미 있습니다: $($Clash -join ', ')`n  덮어쓰지 않으려고 아무것도 만들지 않고 멈췄습니다. 그 이름을 바꾸거나, $Other"; return }
  }
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  Get-ChildItem -Force $EDir | Copy-Item -Destination $Dest -Recurse -Force
  $Log = Join-Path $Dest "wiki\log.md"
  if (Test-Path -LiteralPath $Log) {
    $Today = Get-Date -Format "yyyy-MM-dd"
    $Text = [IO.File]::ReadAllText($Log, [Text.Encoding]::UTF8) -replace "(?m)^- 설치 \| install \|", "- $Today | install |"
    [IO.File]::WriteAllText($Log, $Text, (New-Object Text.UTF8Encoding $false))
  }
  $ExampleRows = @(Read-Manifest (Join-Path $EDir "examples\basic.tsv"))
  $BenchRows = @(Read-Manifest (Join-Path $EDir "examples\benchmark.tsv"))
} finally { Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue }

# ---------------------------------------------------------------- 논문 폴더 안에 만든 위키 표시
# raw\.papers-source의 "."을 보고 Codex 명령과 scripts\가 폴더 전체의 PDF를 읽는다.
$PaperN = 0
if ($InPlace) {
  $Root = (Resolve-Path -LiteralPath $Dest).ProviderPath.TrimEnd('\', '/')
  [IO.File]::WriteAllText((Join-Path (Join-Path $Root "raw") ".papers-source"), ".`n", (New-Object Text.UTF8Encoding $false))   # "."은 이 폴더 자체가 논문 폴더라는 뜻
  $PaperN = @(Get-ChildItem -LiteralPath $Root -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Extension -eq ".pdf" -and $_.FullName.Substring($Root.Length + 1) -notmatch '^((wiki|raw|eval|examples|scripts)[\\/])|(^|[\\/])\.' }).Count
  if ($PaperN -gt 0) { Write-Host "  [OK] 논문 ${PaperN}편이 있는 폴더 안에 위키를 만들었습니다. PDF는 복사하거나 옮기지 않았습니다." }
  else { Write-Host "  [안내] 이 폴더와 하위 폴더에 PDF가 없습니다. 논문 PDF를 넣고 시작하세요." }
}

# ---------------------------------------------------------------- Obsidian (선택)
$ObsExe = Find-Obsidian
$VaultOk = $false
if (-not $Obsidian) {
  if ($ObsExe) { $q = "위키를 Obsidian 보관함으로 등록하고 바로 열까요? [Y/n]" }
  else { $q = "위키를 그래프로 보는 Obsidian(무료)을 설치하고 보관함으로 등록할까요? [Y/n]" }
  $Obsidian = if ((Ask $q "y") -match '^(y|yes|예|ㅇ)') { "yes" } else { "no" }
}
if ($Obsidian -eq "yes") {
  Write-Host "`nObsidian 설정"
  if (-not $ObsExe) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
      Write-Host "  winget으로 Obsidian을 설치합니다 (1~2분)..."
      [void](Invoke-Loud "winget" @("install", "-e", "--id", "Obsidian.Obsidian", "--silent", "--accept-package-agreements", "--accept-source-agreements"))
      $ObsExe = Find-Obsidian
    }
    if (-not $ObsExe) {
      # winget이 없거나 실패하면 공식 배포처(GitHub)에서 설치 파일을 받아 조용히 설치한다.
      try {
        Write-Host "  공식 배포처에서 Obsidian 설치 파일을 받습니다..."
        $rel = Invoke-RestMethod -UseBasicParsing "https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest"
        $asset = $rel.assets | Where-Object { $_.name -match '^Obsidian-[\d.]+\.exe$' } | Select-Object -First 1
        if ($asset) {
          $Setup = Join-Path ([System.IO.Path]::GetTempPath()) $asset.name
          Invoke-WebRequest -UseBasicParsing $asset.browser_download_url -OutFile $Setup
          Start-Process -FilePath $Setup -ArgumentList "/S" -Wait
          Remove-Item $Setup -Force -ErrorAction SilentlyContinue
          $ObsExe = Find-Obsidian
        }
      } catch { }
    }
    if ($ObsExe) { Write-Host "  [OK] Obsidian을 설치했습니다." }
    else { Write-Host "  [안내] Obsidian 자동 설치에 실패했습니다. https://obsidian.md/download 에서 받아 설치해 주세요." }
  }
  # Obsidian이 켜져 있으면 끌 때 보관함 목록을 다시 덮어쓰므로, 먼저 닫아 달라고 한 번 묻는다.
  $Running = Get-Process Obsidian -ErrorAction SilentlyContinue
  if ($Running -and $Interactive) {
    Write-Host "  Obsidian이 열려 있어서 이 위키를 보관함 목록에 넣을 수 없습니다."
    $a = Ask "  Obsidian 창을 모두 닫은 뒤 Enter를 누르세요 (그냥 넘어가려면 n)" ""
    if ($a -notmatch '^(n|no|아니)') { Start-Sleep -Seconds 2; $Running = Get-Process Obsidian -ErrorAction SilentlyContinue }
  }
  if ($Running) {
    Write-Host "  [안내] Obsidian이 아직 실행 중이라 자동 등록을 건너뜁니다. 끝에 나오는 'Obsidian' 안내대로 직접 여세요."
  } else {
    try {
      $Cfg = Join-Path $env:APPDATA "obsidian\obsidian.json"
      if (Test-Path $Cfg) { $Data = Get-Content $Cfg -Raw -Encoding UTF8 | ConvertFrom-Json; Copy-Item $Cfg "$Cfg.bak" -Force }
      else { New-Item -ItemType Directory -Force -Path (Split-Path $Cfg) | Out-Null; $Data = [pscustomobject]@{} }
      if (-not $Data.vaults) { $Data | Add-Member -NotePropertyName vaults -NotePropertyValue ([pscustomobject]@{}) -Force }
      $Full = (Resolve-Path -LiteralPath $Dest).Path
      $Exists = $Data.vaults.PSObject.Properties | Where-Object { $_.Value.path -eq $Full }
      if (-not $Exists) {
        foreach ($p in $Data.vaults.PSObject.Properties) { $p.Value.PSObject.Properties.Remove("open") }
        $Id = -join ((1..16) | ForEach-Object { "{0:x}" -f (Get-Random -Maximum 16) })
        $Data.vaults | Add-Member -NotePropertyName $Id -NotePropertyValue ([pscustomobject]@{ path = $Full; ts = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds(); open = $true })
      }
      [IO.File]::WriteAllText($Cfg, ($Data | ConvertTo-Json -Depth 10 -Compress), (New-Object Text.UTF8Encoding $false))
      Write-Host "  [OK] Obsidian 보관함으로 등록했습니다."
      $VaultOk = $true
    } catch { Write-Host "  [안내] 자동 등록에 실패했습니다. 끝에 나오는 'Obsidian' 안내대로 직접 여세요." }
  }
}

# ---------------------------------------------------------------- Python·pypdf (선택)
# 위키는 Python 없이도 쓸 수 있다. PDF를 쪽 번호와 함께 정확히 읽을 때 쓰인다.
Write-Host "`nPDF 읽기 도구 (Python, pypdf)"
try {
  $P = Find-Python
  if (-not $P.Exe) {
    if ($P.StoreStub) { Write-Host "  지금 보이는 python은 Microsoft Store 바로가기라서 실제 Python이 아닙니다." }
    if (AskYes "  Python이 없습니다. PDF를 쪽 번호와 함께 읽도록 Python을 설치할까요? (약 30MB, 1~2분)" $env:LLM_WIKI_INSTALL_DEPS) {
      if (Get-Command winget -ErrorAction SilentlyContinue) {
        Write-Host "  winget으로 Python을 설치합니다..."
        [void](Invoke-Loud "winget" @("install", "-e", "--id", "Python.Python.3.12", "--scope", "user", "--silent", "--accept-package-agreements", "--accept-source-agreements"))
        Update-PathFromRegistry
        $P = Find-Python
      }
      if (-not $P.Exe) { Write-Host "  [안내] Python 자동 설치에 실패했습니다. https://www.python.org/downloads/ 에서 받아 설치해 주세요. (위키는 Python 없이도 쓸 수 있습니다.)" }
      else { Write-Host "  [OK] Python을 설치했습니다." }
    } else { Write-Host "  [건너뜀] Python 없이도 위키는 쓸 수 있습니다. 나중에 설치하려면:  winget install Python.Python.3.12" }
  }
  if ($P.Exe) {
    $PyName = if ($P.Pre.Count -gt 0) { "py -3" } else { "python" }
    if ((Invoke-Quiet $P.Exe ($P.Pre + @("-c", "import pypdf"))).Ok) { Write-Host "  [OK] Python, PDF 읽기 도구" }
    elseif (AskYes "  PDF 읽기 도구(pypdf, 약 1MB)를 설치할까요?" $env:LLM_WIKI_INSTALL_DEPS) {
      [void](Invoke-Quiet $P.Exe ($P.Pre + @("-m", "pip", "install", "--user", "--quiet", "--disable-pip-version-check", "pypdf")))
      if ((Invoke-Quiet $P.Exe ($P.Pre + @("-c", "import pypdf"))).Ok) { Write-Host "  [OK] PDF 읽기 도구를 설치했습니다." }
      else { Write-Host "  [안내] 자동 설치에 실패했습니다. 나중에:  $PyName -m pip install --user pypdf" }
    } else { Write-Host "  [건너뜀] 나중에 설치하려면:  $PyName -m pip install --user pypdf" }
  }
} catch { Write-Host "  [안내] Python 확인을 건너뜁니다. (위키 사용에는 지장이 없습니다.)" }
if (Get-Command codex -ErrorAction SilentlyContinue) { Write-Host "  [OK] Codex CLI" }
else { Write-Host "  [안내] Codex CLI가 없습니다. ChatGPT 데스크톱 앱의 Codex나 VS Code 확장으로도 쓸 수 있습니다." }

# ---------------------------------------------------------------- 예시 자료 (선택)
# 파일은 이 템플릿에 들어 있지 않고, 목록(examples/*.tsv)의 주소에서 사용자 PC로 직접 받는다.
$GotExamples = 0
$Lines = @("# 예시 자료 출처", "", "아래 원 출처에서 이 PC로 직접 내려받은 자료입니다. 개인 학습·연구 체험용으로만 쓰고, 다시 배포할 때는 각 라이선스를 따르세요.", "")
function Get-ExampleRows($Rows) {
  foreach ($r in $Rows) {
    try {
      $Dir = Join-Path $Dest ($r.Dir -replace '/', '\')
      New-Item -ItemType Directory -Force -Path $Dir | Out-Null
      $Out = Join-Path $Dir $r.File
      Invoke-WebRequest -UseBasicParsing -UserAgent "priormap-installer" $r.Url -OutFile $Out
      if ((Get-Item $Out).Length -gt 10000) { Write-Host "  [OK] $($r.Dir)/$($r.File)" }
      else { Remove-Item $Out -Force; throw "too small" }
      Write-Output "- **$($r.Dir)/$($r.File)**: $($r.Title)"; Write-Output "  - 저자·출처: $($r.Credit)"; Write-Output "  - 원본: $($r.Url)"; Write-Output "  - 라이선스: $($r.License)"
    } catch { Write-Host "  [안내] 받지 못했습니다: $($r.File) ($($r.Url))" }
    if ($r.Url -match 'arxiv\.org') { Start-Sleep -Seconds 2 }
  }
}
# 내 논문을 연결했으면 예시는 묻지 않는다 (환경 변수로 yes를 준 경우만 받는다).
if ($ExampleRows.Count -gt 0 -and ($PaperN -eq 0 -or $env:LLM_WIKI_EXAMPLES)) {
  $WantBench = $BenchRows.Count -gt 0 -and (-not $env:LLM_WIKI_BENCHMARK -or $env:LLM_WIKI_BENCHMARK -match '^(y|yes|1|true)$')
  Write-Host "`n예시 자료"
  if ($Edition -eq "study") { $What = "MIT OpenCourseWare 인공지능 강의자료 $($ExampleRows.Count)개, 약 10MB" }
  else {
    $What = if ($WantBench) { "인체 통신(HBC) Open Access 논문 $($ExampleRows.Count + $BenchRows.Count)편, 약 47MB" } else { "인체 통신(HBC) Open Access 논문 $($ExampleRows.Count)편, 약 10MB" }
    Write-Host "  연습용입니다. 전송률과 pJ/b를 함께 보고한 논문이 적어, 이 예시로 만든 지도에는 점이 1~2개만 찍힙니다."
    Write-Host "  논문 24편으로 채운 모습은 https://proton0902.github.io/PriorMap/ 에서 볼 수 있습니다."
  }
  if (AskYes "  예시 자료($What)를 받아 연습해 볼까요?" $env:LLM_WIKI_EXAMPLES) {
    $Lines += @(Get-ExampleRows $ExampleRows)
    if ($WantBench) { $Lines += @(Get-ExampleRows $BenchRows) }
  }
}
$GotExamples = @($Lines | Where-Object { $_.StartsWith("- **") }).Count
if ($GotExamples -gt 0) { [IO.File]::WriteAllLines((Join-Path $Dest "예시 자료 출처.md"), $Lines, (New-Object Text.UTF8Encoding $false)) }

$Site = "https://proton0902.github.io/PriorMap/#/own"
$Full = (Resolve-Path -LiteralPath $Dest).Path
if ($Edition -eq "study") {
  $Put = "강의자료는 $Full\raw\lectures\<과목>\ , 교재는 $Full\raw\textbooks\ 에 넣고 다시 `$wiki-ingest"
  $SetupSay = if ($GotExamples -gt 0) { "예) `"MIT 6.034 인공지능 한 과목, 예시 자료 폴더 그대로 써줘`"" } else { "예) `"이번 학기 과목은 회로이론, 신호와 시스템`"" }
  $Use = "`$wiki-quiz (퀴즈로 복습), `$wiki-exam (시험 대비 요약), 또는 그냥 질문"
  $AskEx = if ($GotExamples -gt 0) { "예) `"1장에서 말하는 AI의 정의를 쉽게 설명해줘`"" } else { "예) `"3주차 테브난 등가회로 쉽게 설명해줘`"" }
} else {
  $Put = if ($InPlace) { "이 폴더에 PDF를 더 넣고 다시 `$wiki-ingest" } else { "논문 PDF를 $Full\raw\papers\ 에 넣고 다시 `$wiki-ingest" }
}
$Ingest = if ($GotExamples -gt 0) { "raw 폴더의 예시 자료를 읽어 wiki 폴더에 페이지를 만듭니다 (몇 분 걸림)" } else { "raw 폴더에 넣은 자료를 읽어 wiki 폴더에 페이지를 만듭니다" }
$Clip = $false
if (-not $VaultOk) { try { Set-Clipboard -Value $Full -ErrorAction Stop; $Clip = $true } catch { } }
$GetObs = if ($ObsExe) { "" } else { "     (Obsidian이 없으면 먼저 https://obsidian.md/download 에서 설치)`n" }
$ClipNote = if ($Clip) { "   (이 경로를 클립보드에 복사해 두었습니다)" } else { "" }

if ($VaultOk) {
  $Obs = @"
  1. Obsidian에서 위키 열기
     Obsidian이 이 위키를 열어 둡니다. 다른 보관함이 보이면 왼쪽 아래 보관함 이름을 눌러
     목록에서 $(Split-Path $Full -Leaf)를 고르세요.
"@
} else {
  $Obs = @"
  1. Obsidian에서 위키 열기 (영어 화면은 괄호 안 이름)
$GetObs     ① 왼쪽 아래 보관함 이름 클릭 → '보관함 관리하기...' (Manage vaults...)
        (처음 실행이라 시작 화면이 보이면 바로 ②로)
     ② '보관함 폴더 열기' (Open folder as vault) 옆 [열기] (Open)
     ③ 폴더 선택 창 위쪽 주소창에 붙여넣기(Ctrl+V) → Enter → [폴더 선택]
        $Full$ClipNote
     ④ '이 보관함의 작성자를 신뢰하시나요?' 창이 뜨면 아무 버튼이나 눌러도 됩니다 (플러그인 없음)
"@
}
if ($Edition -eq "study") {
Write-Host @"

설치 완료 ($Label): $Full

다음 단계
$Obs
  2. Codex에서 같은 폴더를 프로젝트로 열기
  3. Codex 입력창에 차례로 입력
     `$wiki-setup     처음 한 번. 묻는 말에 답합니다. $SetupSay
     `$wiki-ingest    $Ingest
  4. Obsidian에서 결과 보기: 왼쪽 wiki 폴더 → index.md, Ctrl+G 로 그래프 뷰
     그 밖에: $Use
     $AskEx
  자료 추가: $Put

"@
} else {
$First = if ($PaperN -gt 0 -or $GotExamples -gt 0) { "" } else { "`n     (먼저 논문 PDF를 $Full\raw\papers\ 에 넣으세요)" }
$ObsNote = $Obs -replace '(?m)^  1\. ', '  '
Write-Host @"

설치 완료: $Full

다음 단계
  1. 이 폴더를 Codex 프로젝트의 "기본 폴더"로 추가 (빼먹으면 `$wiki-... 명령이 안 보입니다)
     ① 왼쪽 목록에서 지금 프로젝트 이름 옆 ⋯ 클릭
     ② 로컬 프로젝트 설정 (Edit project)
     ③ 폴더 추가 (Add folder) → $Full 선택
     ④ 추가한 폴더에서 [기본으로 설정] (Make primary) → 저장
     ⑤ 그 프로젝트에서 새 채팅
  2. 새 채팅에 `$ 를 치면 명령 목록이 뜹니다. 아래 순서로 하나씩 고르세요$First
     `$wiki-setup     논문을 훑어 분야·지표 초안을 보여 줍니다. 고칠 것이 없으면 바로 다음으로
     `$wiki-ingest    논문을 읽어 위키로 정리합니다 (논문 수만큼 시간이 걸림, 멈춰도 이어집니다)
     `$wiki-map       쪽 번호가 달린 숫자 표를 만듭니다
     `$wiki-lint      빠진 근거와 모순을 점검합니다 (권장)
  3. 사이트에서 보기: https://proton0902.github.io/PriorMap/#/own
     맨 위 [위키 폴더 연결] → 위 폴더 선택 (Chrome·Edge)

  논문 추가: $Put
  더 자세한 안내: $Site

(선택) Obsidian으로 위키 보기
$ObsNote

"@
}
if (-not $env:LLM_WIKI_NO_OPEN) {
  if ($Obsidian -eq "yes" -and $ObsExe -and $VaultOk) {
    Start-Process ("obsidian://open?path=" + [uri]::EscapeDataString((Join-Path $Full "wiki\index.md")))
  } else { Start-Process explorer.exe $Dest }
}
}
