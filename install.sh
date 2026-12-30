#!/usr/bin/env bash
# PriorMap 설치 스크립트 (macOS / Linux)
#
#   curl -fsSL https://raw.githubusercontent.com/proton0902/PriorMap/main/install.sh | bash
#
# PriorMap은 Karpathy의 LLM Wiki 방식으로 논문을 위키로 정리하고, 그 위에 비교표·Pareto Frontier를 그립니다.
# 옵션:  --research                연구자용 위키 (기본값)
#        --with-obsidian           Obsidian 설치(가능하면)와 보관함 등록까지
#        --papers=폴더              내 논문 PDF가 모인 폴더. 그 폴더 안에 위키를 바로 만든다 (PDF는 옮기거나 고치지 않음)
#                                  환경 변수 LLM_WIKI_PAPERS로도 지정 가능
#        환경 변수 LLM_WIKI_INSTALL_DEPS=yes|no (Python·pypdf 자동 설치), LLM_WIKI_EXAMPLES=yes|no (예시 자료)
#        --no-obsidian             Obsidian 관련 질문 생략
#        경로                       설치 위치 (기본: ~/PriorMap-Wiki)
set -euo pipefail

OWNER="proton0902"
REPO="PriorMap"
BRANCH="main"
RAW_URL="https://raw.githubusercontent.com/$OWNER/$REPO/$BRANCH/install.sh"

EDITION="${LLM_WIKI_EDITION:-}"
OBSIDIAN="${LLM_WIKI_OBSIDIAN:-}"
DEST="${LLM_WIKI_DIR:-}"
PAPERS_DIR="${LLM_WIKI_PAPERS:-}"
IN_PLACE=""
for arg in "$@"; do
  case "$arg" in
    --study) EDITION="study" ;;
    --research) EDITION="research" ;;
    --with-obsidian) OBSIDIAN="yes" ;;
    --no-obsidian) OBSIDIAN="no" ;;
    --papers=*) PAPERS_DIR="${arg#--papers=}" ;;
    -*) printf '알 수 없는 옵션: %s\n' "$arg" >&2; exit 1 ;;
    *) DEST="$arg" ;;
  esac
done

say()  { printf '%s\n' "$*"; }
fail() { printf '\n[설치 중단] %s\n' "$*" >&2; exit 1; }
# curl | bash 로 실행해도 키보드 입력을 받을 수 있으면 물어본다
ask()  {
  local prompt="$1" default="$2" ans=""
  if [ -r /dev/tty ] && [ -z "${LLM_WIKI_NONINTERACTIVE:-}" ]; then
    printf '%s' "$prompt" > /dev/tty
    read -r ans < /dev/tty || ans=""
  fi
  printf '%s' "${ans:-$default}"
}

say ""
say "PriorMap 설치를 시작합니다. (논문 위키 + 비교표·Pareto Frontier)"

# 학습용(--study)은 숨은 옵션으로만 남겨 둔다. 기본은 연구자용.
EDITION="${EDITION:-research}"
case "$EDITION" in research|study) ;; *) fail "판 이름은 research 또는 study 입니다." ;; esac
if [ "$EDITION" = "study" ]; then LABEL="학습용"; DEFAULT_DEST="$HOME/Study-Wiki"; else LABEL="연구자용"; DEFAULT_DEST="$HOME/PriorMap-Wiki"; fi
DEST="${DEST:-$DEFAULT_DEST}"
case "$DEST" in "~"*) DEST="$HOME${DEST#\~}" ;; esac

# 내 논문 폴더 (연구자용). 폴더가 있으면 그 폴더 안에 위키를 바로 만든다. PDF는 복사하거나 옮기지 않는다.
clean_dir() {  # 따옴표와 ~를 풀고 절대 경로로. 폴더가 아니면 실패
  local d="$1"
  d="${d%\"}"; d="${d#\"}"; d="${d%\'}"; d="${d#\'}"
  case "$d" in "~"*) d="$HOME${d#\~}" ;; esac
  [ -d "$d" ] && (cd "$d" && pwd -P)
}
if [ "$EDITION" = "research" ]; then
  # 예전 안내대로 복사를 고른 경우: 논문 폴더에 파일을 만들기 전에 멈추고 알린다
  [ "${LLM_WIKI_PAPERS_MODE:-}" != "copy" ] || [ -z "$PAPERS_DIR" ] || fail "복사 방식은 없어졌습니다. 이제 논문 폴더 안에 위키를 바로 만듭니다. 그렇게 하려면 LLM_WIKI_PAPERS_MODE를 지우고 다시 실행하세요."
  say ""
  say "내 논문 폴더"
  [ -n "$PAPERS_DIR" ] || PAPERS_DIR="$(ask "  반도체 회로 논문 PDF가 모여 있는 폴더가 있으면 경로를 붙여넣으세요. 그 폴더 안에 위키를 만듭니다 (없으면 그냥 Enter): " "")"
  if [ -n "$PAPERS_DIR" ]; then
    DEST="$(clean_dir "$PAPERS_DIR")" || fail "논문 폴더를 찾지 못했습니다: $PAPERS_DIR
  경로를 확인하고 다시 실행하세요."
    IN_PLACE="yes"
  else
    say "  [건너뜀] 새 폴더에 위키를 만듭니다. 나중에 raw/papers/에 PDF를 넣으면 됩니다."
  fi
fi

say "판: $LABEL"
say "설치 위치: $DEST"

# 1. 기존 폴더 보호
if [ -n "$IN_PLACE" ]; then
  OTHER="쓸 논문 PDF만 새 폴더에 모은 뒤, 그 폴더 경로로 다시 설치하세요."
  if [ "$DEST" = "/" ] || [ "$DEST" = "$(cd "$HOME" && pwd -P)" ]; then fail "홈 폴더나 최상위 폴더에는 바로 만들 수 없습니다. $OTHER"; fi
  if [ -e "$DEST/zotero.sqlite" ] || [ -e "$DEST/../zotero.sqlite" ]; then fail "Zotero가 관리하는 폴더에는 만들지 않습니다(Zotero 자료가 꼬일 수 있습니다). $OTHER"; fi
  [ -w "$DEST" ] || fail "'$DEST' 폴더에 쓸 수 없습니다. $OTHER"
elif [ -e "$DEST" ] && [ -n "$(ls -A "$DEST" 2>/dev/null)" ]; then
  fail "'$DEST' 폴더가 이미 있고 비어 있지 않습니다. 다른 위치를 지정하세요.
  예) curl -fsSL $RAW_URL | bash -s -- --$EDITION ~/My-Wiki"
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# 2. 템플릿 받기 (git 없이 압축 파일로)
if [ -n "${LLM_WIKI_SRC:-}" ]; then
  SRC="$LLM_WIKI_SRC"            # 테스트용: 로컬 폴더에서 설치
else
  command -v curl >/dev/null || fail "curl이 필요합니다."
  curl -fsSL "https://codeload.github.com/$OWNER/$REPO/tar.gz/refs/heads/$BRANCH" -o "$TMP/kit.tgz" \
    || fail "템플릿을 내려받지 못했습니다. 인터넷 연결을 확인하세요."
  tar -xzf "$TMP/kit.tgz" -C "$TMP"
  SRC="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
fi
EDIR="$SRC/editions/$EDITION"
[ -f "$EDIR/AGENTS.md" ] || fail "템플릿 파일($EDITION/AGENTS.md)을 찾지 못했습니다."
if [ -n "$IN_PLACE" ]; then
  if grep -q PriorMap "$DEST/AGENTS.md" 2>/dev/null && [ -d "$DEST/.agents/skills/wiki-setup" ]; then
    fail "이 논문 폴더에는 이미 PriorMap 위키가 있습니다: $DEST
  다시 설치할 필요 없이 이 폴더를 그대로 쓰면 됩니다."
  fi
  # 같은 이름의 파일·폴더가 하나라도 있으면 아무것도 쓰지 않고 멈춘다
  CLASH=""
  while IFS= read -r name; do if [ -e "$DEST/$name" ] || [ -L "$DEST/$name" ]; then CLASH="$CLASH $name"; fi; done < <(ls -A "$EDIR")
  [ -z "$CLASH" ] || fail "논문 폴더에 위키와 이름이 같은 것이 이미 있습니다:$CLASH
  덮어쓰지 않으려고 아무것도 만들지 않고 멈췄습니다. 그 이름을 바꾸거나, $OTHER"
fi

# 3. 복사
mkdir -p "$DEST"
( cd "$EDIR" && tar -cf - . ) | ( cd "$DEST" && tar -xf - )
TODAY="$(date +%Y-%m-%d)"
if [ -f "$DEST/wiki/log.md" ]; then
  sed -i.bak "s/^- 설치 | install |/- $TODAY | install |/" "$DEST/wiki/log.md" && rm -f "$DEST/wiki/log.md.bak"
fi

# 예/아니오 질문. 환경 변수로 정해 두었으면 묻지 않고, 물어볼 수 없는 환경이면 "아니오".
ask_yes() {
  local prompt="$1" preset="${2:-}"
  if [ -n "$preset" ]; then case "$preset" in y|Y|yes|1|true) return 0 ;; *) return 1 ;; esac; fi
  if [ ! -r /dev/tty ] || [ -n "${LLM_WIKI_NONINTERACTIVE:-}" ]; then return 1; fi
  case "$(ask "$prompt [Y/n]: " y)" in y|Y|yes|예|ㅇ) return 0 ;; *) return 1 ;; esac
}
IS_MAC=""; [ "$(uname)" = "Darwin" ] && IS_MAC="yes"

# 진짜로 실행되는 python3인지 확인한다.
# macOS의 /usr/bin/python3는 Xcode 도구가 없으면 설치 창만 띄우는 바로가기이므로 먼저 걸러낸다.
has_python3() {
  command -v python3 >/dev/null 2>&1 || return 1
  if [ -n "$IS_MAC" ] && [ "$(command -v python3)" = "/usr/bin/python3" ]; then
    xcode-select -p >/dev/null 2>&1 || return 1
  fi
  python3 -c 'import sys' >/dev/null 2>&1
}

# 4. 논문 폴더 안에 만든 위키라고 적어 둔다 (raw/.papers-source의 "."). Codex 명령과 scripts/가 이것을 보고 폴더 전체의 PDF를 읽는다.
PAPER_N=0
if [ -n "$IN_PLACE" ]; then
  printf '.\n' > "$DEST/raw/.papers-source"     # "."은 이 폴더 자체가 논문 폴더라는 뜻
  PAPER_N="$(find "$DEST" \( -path "$DEST/wiki" -o -path "$DEST/eval" -o -path "$DEST/examples" -o -path "$DEST/scripts" -o -path "$DEST/raw" -o -name '.?*' \) -prune -o -type f -iname '*.pdf' -print | wc -l | tr -d ' ')"
  if [ "$PAPER_N" -gt 0 ]; then say "  [OK] 논문 ${PAPER_N}편이 있는 폴더 안에 위키를 만들었습니다. PDF는 복사하거나 옮기지 않았습니다."
  else say "  [안내] 이 폴더와 하위 폴더에 PDF가 없습니다. 논문 PDF를 넣고 시작하세요."; fi
fi

# 5. Obsidian (선택)
has_obsidian() {
  [ -d "/Applications/Obsidian.app" ] || [ -d "$HOME/Applications/Obsidian.app" ] || command -v obsidian >/dev/null 2>&1
}
OBS_APP=""; has_obsidian && OBS_APP="yes"
if [ -z "$OBSIDIAN" ]; then
  if [ -n "$OBS_APP" ]; then q="위키를 Obsidian 보관함으로 등록하고 바로 열까요? [Y/n]: "
  else q="위키를 그래프로 보는 Obsidian(무료)을 설치하고 보관함으로 등록할까요? [Y/n]: "; fi
  case "$(ask "$q" y)" in y|Y|yes|예|ㅇ) OBSIDIAN="yes" ;; *) OBSIDIAN="no" ;; esac
fi

install_obsidian_mac() {
  # Homebrew가 있으면 brew로, 없으면 공식 배포처(GitHub)의 dmg를 받아 ~/Applications에 복사한다.
  if command -v brew >/dev/null 2>&1; then
    say "  Homebrew로 Obsidian을 설치합니다..."
    brew install --cask obsidian >/dev/null 2>&1 && return 0
  fi
  say "  공식 배포처에서 Obsidian을 받습니다 (약 150MB)..."
  local url mnt
  url="$(curl -fsSL https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest 2>/dev/null \
        | grep -o '"browser_download_url": *"[^"]*Obsidian-[0-9.]*\.dmg"' | head -n 1 | sed 's/.*"\(https[^"]*\)"/\1/')" || true
  [ -n "$url" ] || return 1
  curl -fsSL "$url" -o "$TMP/Obsidian.dmg" || return 1
  mnt="$(hdiutil attach -nobrowse -readonly "$TMP/Obsidian.dmg" 2>/dev/null | grep -o '/Volumes/.*' | head -n 1)" || return 1
  [ -d "$mnt/Obsidian.app" ] || { hdiutil detach "$mnt" -quiet || true; return 1; }
  mkdir -p "$HOME/Applications"
  cp -R "$mnt/Obsidian.app" "$HOME/Applications/" || { hdiutil detach "$mnt" -quiet || true; return 1; }
  hdiutil detach "$mnt" -quiet || true
}

obsidian_running() { pgrep -xq Obsidian 2>/dev/null || pgrep -x obsidian >/dev/null 2>&1; }

register_vault() {
  # Obsidian 보관소 목록(obsidian.json)에 이 폴더를 추가한다. 기존 파일은 .bak으로 백업.
  local cfg
  if [ -n "$IS_MAC" ]; then cfg="$HOME/Library/Application Support/obsidian/obsidian.json"
  else cfg="${XDG_CONFIG_HOME:-$HOME/.config}/obsidian/obsidian.json"; fi
  has_python3 || return 1
  # Obsidian이 켜져 있으면 끌 때 보관함 목록을 다시 덮어쓰므로, 먼저 닫아 달라고 한 번 묻는다.
  if obsidian_running && [ -r /dev/tty ] && [ -z "${LLM_WIKI_NONINTERACTIVE:-}" ]; then
    say "  Obsidian이 열려 있어서 이 위키를 보관함 목록에 넣을 수 없습니다."
    case "$(ask "  Obsidian을 완전히 종료(Mac은 Cmd+Q)한 뒤 Enter를 누르세요 (그냥 넘어가려면 n): " "")" in
      n|N|no|아니*) ;;
      *) sleep 2 ;;
    esac
  fi
  if obsidian_running; then
    say "  [안내] Obsidian이 아직 실행 중이라 자동 등록을 건너뜁니다. 끝에 나오는 'Obsidian' 안내대로 직접 여세요."
    return 1
  fi
  python3 - "$cfg" "$DEST" <<'PY' || return 1
import json, os, secrets, shutil, sys, time
cfg, dest = sys.argv[1], os.path.abspath(sys.argv[2])
data = {}
if os.path.exists(cfg):
    try:
        data = json.load(open(cfg, encoding="utf-8"))
    except Exception:
        sys.exit(1)          # 알 수 없는 형식이면 건드리지 않는다
    shutil.copy2(cfg, cfg + ".bak")
vaults = data.setdefault("vaults", {})
if not any(v.get("path") == dest for v in vaults.values()):
    for v in vaults.values():
        v.pop("open", None)
    vaults[secrets.token_hex(8)] = {"path": dest, "ts": int(time.time() * 1000), "open": True}
os.makedirs(os.path.dirname(cfg), exist_ok=True)
json.dump(data, open(cfg, "w", encoding="utf-8"))
PY
}

# 6. Python·pypdf (선택). 위키는 Python 없이도 쓸 수 있고, PDF를 쪽 번호와 함께 읽을 때 쓰인다.
# 보관소 등록에도 python3가 필요하므로 Obsidian 등록보다 먼저 한다.
install_python() {
  if command -v brew >/dev/null 2>&1; then
    say "  Homebrew로 Python을 설치합니다..."
    brew install python >/dev/null 2>&1 && hash -r && has_python3 && return 0
  fi
  if [ -n "$IS_MAC" ]; then
    say "  macOS 개발자 도구(Python 포함) 설치 창을 엽니다. 창에서 '설치'를 누르고 끝날 때까지 기다려 주세요."
    xcode-select --install >/dev/null 2>&1 || true
    local i=0
    while [ $i -lt 120 ] && ! has_python3; do sleep 5; i=$((i + 1)); done   # 최대 10분
    has_python3
    return
  fi
  local SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
  if command -v apt-get >/dev/null 2>&1; then $SUDO apt-get install -y python3 python3-pip </dev/tty
  elif command -v dnf >/dev/null 2>&1; then $SUDO dnf install -y python3 python3-pip </dev/tty
  elif command -v pacman >/dev/null 2>&1; then $SUDO pacman -S --noconfirm python python-pip </dev/tty
  else return 1; fi
  hash -r; has_python3
}
install_pypdf() {
  python3 -m pip install --user --quiet --disable-pip-version-check pypdf >/dev/null 2>&1 \
    || python3 -m pip install --user --quiet --disable-pip-version-check --break-system-packages pypdf >/dev/null 2>&1 \
    || true
  python3 -c "import pypdf" >/dev/null 2>&1
}

say ""
say "PDF 읽기 도구 (Python, pypdf)"
if ! has_python3; then
  if ask_yes "  Python 3이 없습니다. PDF를 쪽 번호와 함께 읽도록 설치할까요?" "${LLM_WIKI_INSTALL_DEPS:-}"; then
    if install_python; then say "  [OK] Python을 설치했습니다."
    else say "  [안내] Python 자동 설치에 실패했습니다. https://www.python.org/downloads/ 에서 받아 설치해 주세요. (위키는 Python 없이도 쓸 수 있습니다.)"; fi
  else
    say "  [건너뜀] Python 없이도 위키는 쓸 수 있습니다. 나중에 https://www.python.org/downloads/ 에서 설치할 수 있습니다."
  fi
fi
if has_python3; then
  if python3 -c "import pypdf" >/dev/null 2>&1 || command -v pdftotext >/dev/null 2>&1; then
    say "  [OK] Python, PDF 읽기 도구"
  elif ask_yes "  PDF 읽기 도구(pypdf, 약 1MB)를 설치할까요?" "${LLM_WIKI_INSTALL_DEPS:-}"; then
    if install_pypdf; then say "  [OK] PDF 읽기 도구를 설치했습니다."
    else say "  [안내] 자동 설치에 실패했습니다. 나중에:  python3 -m pip install --user pypdf"; fi
  else
    say "  [건너뜀] 나중에 설치하려면:  python3 -m pip install --user pypdf"
  fi
fi
if command -v codex >/dev/null 2>&1; then
  say "  [OK] Codex CLI"
else
  say "  [안내] Codex CLI가 없습니다. ChatGPT 데스크톱 앱의 Codex나 VS Code 확장으로도 쓸 수 있습니다."
fi

VAULT_OK=""
if [ "$OBSIDIAN" = "yes" ]; then
  say ""
  say "Obsidian 설정"
  if [ -z "$OBS_APP" ]; then
    if [ -n "$IS_MAC" ]; then
      if install_obsidian_mac && has_obsidian; then OBS_APP="yes"; say "  [OK] Obsidian을 설치했습니다."
      else say "  [안내] Obsidian 자동 설치에 실패했습니다. https://obsidian.md/download 에서 받아 주세요."; fi
    else
      say "  [안내] https://obsidian.md/download 에서 Obsidian을 받아 설치해 주세요."
    fi
  fi
  if register_vault; then
    VAULT_OK="yes"
    say "  [OK] Obsidian 보관함으로 등록했습니다."
  else
    say "  [안내] 자동 등록을 건너뛰었습니다. 끝에 나오는 'Obsidian' 안내대로 직접 여세요."
  fi
fi

# 7. 예시 자료 (선택). 파일은 이 템플릿에 들어 있지 않고, 목록(examples/*.tsv)의 주소에서 이 PC로 직접 받는다.
#    목록은 위키 폴더의 examples/*.tsv 에 함께 복사되므로, 나중에 Codex에서 $wiki-examples 로도 받을 수 있다.
GOT_EXAMPLES=0
CREDITS="$TMP/credits.md"
fetch_manifest() {  # $1 = 목록 파일
  local manifest="$1" dir file url title credit license
  [ -f "$CREDITS" ] || printf '# 예시 자료 출처\n\n아래 원 출처에서 이 PC로 직접 내려받은 자료입니다. 개인 학습·연구 체험용으로만 쓰고, 다시 배포할 때는 각 라이선스를 따르세요.\n\n' > "$CREDITS"
  while IFS="$(printf '\t')" read -r dir file url title credit license; do
    case "$dir" in ''|'#'*) continue ;; esac
    mkdir -p "$DEST/$dir"
    if curl -fsSL -A "priormap-installer" "$url" -o "$DEST/$dir/$file" 2>/dev/null \
       && [ "$(wc -c < "$DEST/$dir/$file")" -gt 10000 ]; then
      say "  [OK] $dir/$file"
      GOT_EXAMPLES=$((GOT_EXAMPLES + 1))
      printf -- '- **%s/%s**: %s\n  - 저자·출처: %s\n  - 원본: %s\n  - 라이선스: %s\n' "$dir" "$file" "$title" "$credit" "$url" "$license" >> "$CREDITS"
    else
      rm -f "$DEST/$dir/$file"
      say "  [안내] 받지 못했습니다: $file ($url)"
    fi
    case "$url" in *arxiv.org*) sleep 2 ;; esac
  done < "$manifest"
}
MANIFEST="$SRC/editions/$EDITION/examples/basic.tsv"
BENCH="$SRC/editions/$EDITION/examples/benchmark.tsv"
# 내 논문을 연결했으면 예시는 묻지 않는다 (환경 변수로 yes를 준 경우만 받는다).
if [ -f "$MANIFEST" ] && { [ "$PAPER_N" -eq 0 ] || [ -n "${LLM_WIKI_EXAMPLES:-}" ]; }; then
  N="$(grep -c '^raw' "$MANIFEST" || true)"
  WANT_BENCH=""
  if [ -f "$BENCH" ]; then
    case "${LLM_WIKI_BENCHMARK:-yes}" in y|Y|yes|1|true) WANT_BENCH="yes"; N=$((N + $(grep -c '^raw' "$BENCH" || true))) ;; esac
  fi
  say ""
  say "예시 자료"
  if [ "$EDITION" = "study" ]; then WHAT="MIT OpenCourseWare 인공지능 강의자료 ${N}개, 약 10MB"
  else
    WHAT="인체 통신(HBC) Open Access 논문 ${N}편, 약 $([ -n "$WANT_BENCH" ] && echo 47 || echo 10)MB"
    say "  연습용입니다. 전송률과 pJ/b를 함께 보고한 논문이 적어, 이 예시로 만든 지도에는 점이 1~2개만 찍힙니다."
    say "  논문 24편으로 채운 모습은 https://proton0902.github.io/PriorMap/ 에서 볼 수 있습니다."
  fi
  if ask_yes "  예시 자료(${WHAT})를 받아 연습해 볼까요?" "${LLM_WIKI_EXAMPLES:-}"; then
    fetch_manifest "$MANIFEST"
    [ -n "$WANT_BENCH" ] && fetch_manifest "$BENCH"
  fi
fi
[ "$GOT_EXAMPLES" -gt 0 ] && cp "$CREDITS" "$DEST/예시 자료 출처.md"

SITE="https://proton0902.github.io/PriorMap/#/own"
DEST="$(cd "$DEST" && pwd)"
if [ "$EDITION" = "study" ]; then
  PUT="강의자료는 $DEST/raw/lectures/<과목>/ , 교재는 $DEST/raw/textbooks/ 에 넣고 다시 \$wiki-ingest"
  if [ "$GOT_EXAMPLES" -gt 0 ]; then SETUP_SAY='예) "MIT 6.034 인공지능 한 과목, 예시 자료 폴더 그대로 써줘"'
  else SETUP_SAY='예) "이번 학기 과목은 회로이론, 신호와 시스템"'; fi
  USE='$wiki-quiz (퀴즈로 복습), $wiki-exam (시험 대비 요약), 또는 그냥 질문'
  if [ "$GOT_EXAMPLES" -gt 0 ]; then ASK_EX='예) "1장에서 말하는 AI의 정의를 쉽게 설명해줘"'
  else ASK_EX='예) "3주차 테브난 등가회로 쉽게 설명해줘"'; fi
else
  if [ -n "$IN_PLACE" ]; then PUT="이 폴더에 PDF를 더 넣고 다시 \$wiki-ingest"
  else PUT="논문 PDF를 $DEST/raw/papers/ 에 넣고 다시 \$wiki-ingest"; fi
fi
if [ "$GOT_EXAMPLES" -gt 0 ]; then INGEST="raw 폴더의 예시 자료를 읽어 wiki 폴더에 페이지를 만듭니다 (몇 분 걸림)"
else INGEST="raw 폴더에 넣은 자료를 읽어 wiki 폴더에 페이지를 만듭니다"; fi

if [ -n "$VAULT_OK" ]; then
  OBS_STEPS="  1. Obsidian에서 위키 열기
     Obsidian이 이 위키를 열어 둡니다. 다른 보관함이 보이면 왼쪽 아래 보관함 이름을 눌러
     목록에서 $(basename "$DEST")를 고르세요."
else
  CLIP_NOTE=""
  if [ -n "$IS_MAC" ] && printf '%s' "$DEST" | pbcopy 2>/dev/null; then CLIP_NOTE="   (이 경로를 클립보드에 복사해 두었습니다)"; fi
  GET_OBS=""
  has_obsidian || GET_OBS="     (Obsidian이 없으면 먼저 https://obsidian.md/download 에서 설치)
"
  if [ -n "$IS_MAC" ]; then PICK="폴더 선택 창에서 Cmd+Shift+G → 아래 경로 붙여넣기(Cmd+V) → Enter → [열기]"
  else PICK="폴더 선택 창에서 Ctrl+L → 아래 경로 입력 → Enter → [열기]"; fi
  OBS_STEPS="  1. Obsidian에서 위키 열기 (영어 화면은 괄호 안 이름)
${GET_OBS}     ① 왼쪽 아래 보관함 이름 클릭 → '보관함 관리하기...' (Manage vaults...)
        (처음 실행이라 시작 화면이 보이면 바로 ②로)
     ② '보관함 폴더 열기' (Open folder as vault) 옆 [열기] (Open)
     ③ $PICK
        $DEST$CLIP_NOTE
     ④ '이 보관함의 작성자를 신뢰하시나요?' 창이 뜨면 아무 버튼이나 눌러도 됩니다 (플러그인 없음)"
fi

if [ "$EDITION" = "study" ]; then
cat <<MSG

설치 완료 ($LABEL): $DEST

다음 단계
$OBS_STEPS
  2. Codex에서 같은 폴더를 프로젝트로 열기
  3. Codex 입력창에 차례로 입력
     \$wiki-setup     처음 한 번. 묻는 말에 답합니다. $SETUP_SAY
     \$wiki-ingest    $INGEST
  4. Obsidian에서 결과 보기: 왼쪽 wiki 폴더 → index.md, Cmd+G(Windows·Linux는 Ctrl+G)로 그래프 뷰
     그 밖에: $USE
     $ASK_EX
  자료 추가: $PUT

MSG
else
if [ "$PAPER_N" -gt 0 ] || [ "$GOT_EXAMPLES" -gt 0 ]; then FIRST=""
else FIRST="
     (먼저 논문 PDF를 $DEST/raw/papers/ 에 넣으세요)"; fi
cat <<MSG

설치 완료: $DEST

다음 단계
  1. 이 폴더를 Codex 프로젝트의 "기본 폴더"로 추가 (빼먹으면 \$wiki-... 명령이 안 보입니다)
     ① 왼쪽 목록에서 지금 프로젝트 이름 옆 ⋯ 클릭
     ② 로컬 프로젝트 설정 (Edit project)
     ③ 폴더 추가 (Add folder) → $DEST 선택
     ④ 추가한 폴더에서 [기본으로 설정] (Make primary) → 저장
     ⑤ 그 프로젝트에서 새 채팅
     터미널이라면:  cd "$DEST" && codex
  2. 새 채팅에 \$ 를 치면 명령 목록이 뜹니다. 아래 순서로 하나씩 고르세요$FIRST
     \$wiki-setup     논문을 훑어 분야·지표 초안을 보여 줍니다. 고칠 것이 없으면 바로 다음으로
     \$wiki-ingest    논문을 읽어 위키로 정리합니다 (논문 수만큼 시간이 걸림, 멈춰도 이어집니다)
     \$wiki-map       쪽 번호가 달린 숫자 표를 만듭니다
     \$wiki-lint      빠진 근거와 모순을 점검합니다 (권장)
  3. 사이트에서 보기: https://proton0902.github.io/PriorMap/#/own
     맨 위 [위키 폴더 연결] → 위 폴더 선택 (Chrome·Edge)

  논문 추가: $PUT
  더 자세한 안내: $SITE

(선택) Obsidian으로 위키 보기
$(printf '%s\n' "$OBS_STEPS" | sed 's/^  1\. /  /')

MSG
fi

if [ -n "$IS_MAC" ] && [ -z "${LLM_WIKI_NO_OPEN:-}" ]; then
  if [ -n "$VAULT_OK" ] && [ -n "$OBS_APP" ]; then
    open "obsidian://open?path=$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$DEST/wiki/index.md")" 2>/dev/null || true
  else
    open "$DEST" 2>/dev/null || true
  fi
fi
exit 0
