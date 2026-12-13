# PriorMap: 선행연구 지도

**회로 논문의 비교표와 Pareto 지도를 만들고, 모든 숫자를 원문 PDF의 해당 쪽과 이어 주는 선행연구 도구입니다.**

- 예시 사이트: **https://proton0902.github.io/PriorMap/** (인체 통신(HBC) 회로 논문 50편)
- 설치 안내: https://proton0902.github.io/PriorMap/install.html

ISSCC·JSSC 논문을 쓸 때 가장 손이 많이 가는 일은 Comparison Table입니다. 논문마다 TX만, RX만, 송수신기 전체(TRX)를 따로 보고하고, 추정값과 측정값이 섞이고, 숫자가 본문·표·그림 어디에 있는지도 제각각입니다. PriorMap은 이 일을 이렇게 나눕니다.

1. **Codex가 논문을 위키로 정리합니다.** 논문 하나가 위키 페이지 하나가 되고, 공정·전송률·pJ/b·전력·변조 같은 숫자에 **쪽 번호**가 붙습니다. (Andrej Karpathy가 공개한 LLM Wiki 방식)
2. **위키에서 숫자 표를 뽑습니다** (`$wiki-map` → `wiki/metrics/fom.csv`).
3. **PriorMap 사이트가 그 표를 그립니다.** Pareto 지도와 Research Gap, Comparison Table(맞춤 FoM 포함), Knowledge Graph, 회로 기법 찾기, 질의응답 예시. 어떤 점이나 칸을 눌러도 원문 PDF의 그 쪽이 열리고, 공개(Open Access) 논문이면 그 숫자에 형광펜이 칠해집니다.

## 설치

설치하면 홈 폴더에 `PriorMap-Wiki` 폴더가 생깁니다. 이 폴더가 내 논문 위키입니다. 기존 폴더는 덮어쓰지 않습니다.

### Codex에게 맡기기 (추천)

ChatGPT 데스크톱 앱에 학교 ChatGPT Edu 계정으로 로그인하고, Codex에서 아무 폴더나 프로젝트로 연 뒤 아래 문장을 보내세요.

```
https://github.com/proton0902/PriorMap 의 README를 읽고, PriorMap 위키를 내 홈 폴더에 설치해줘.
```

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/proton0902/PriorMap/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/proton0902/PriorMap/main/install.ps1 | iex
```

### 터미널 없이

[ZIP](https://github.com/proton0902/PriorMap/archive/refs/heads/main.zip)을 받아 `editions/research` 폴더를 원하는 곳에 복사하고 이름을 `PriorMap-Wiki`로 바꿉니다.

설치 중에 세 가지를 **동의를 묻고** 진행합니다. Enter(예)만 누르면 끝납니다.

- **Obsidian**(위키를 그래프로 보기, 선택): 없으면 설치하고 보관함으로 등록합니다.
- **Python + pypdf**(PDF를 쪽 번호와 함께 읽기): 없으면 설치합니다.
- **예시 논문**: PriorMap 예시에 쓴 인체 통신(HBC) Open Access 논문 3편(추가로 5편 더)을 `raw/papers/`에 받습니다. 저자·라이선스는 `예시 자료 출처.md`에 적힙니다.

<details><summary>Codex(AI 에이전트)가 이 README를 읽고 설치할 때</summary>

설치 스크립트는 질문에 키보드로 답하는 방식이라, 에이전트가 실행할 때는 환경 변수로 답을 미리 넘깁니다.

1. 사용자에게 한 번에 묻습니다: Obsidian 설치·등록 여부, 예시 논문 받기 여부. 답이 없으면 예·예로 합니다.
2. 운영체제에 맞게 실행합니다. 인터넷 접속과 홈 폴더 쓰기 승인이 필요합니다.
   - Windows (PowerShell):
     ```powershell
     $env:LLM_WIKI_NONINTERACTIVE="1"; $env:LLM_WIKI_OBSIDIAN="yes"; $env:LLM_WIKI_INSTALL_DEPS="yes"; $env:LLM_WIKI_EXAMPLES="yes"; $env:LLM_WIKI_BENCHMARK="no"
     irm https://raw.githubusercontent.com/proton0902/PriorMap/main/install.ps1 | iex
     ```
   - macOS / Linux:
     ```bash
     LLM_WIKI_NONINTERACTIVE=1 LLM_WIKI_INSTALL_DEPS=yes LLM_WIKI_EXAMPLES=yes LLM_WIKI_BENCHMARK=no \
       bash -c "$(curl -fsSL https://raw.githubusercontent.com/proton0902/PriorMap/main/install.sh)" -- --with-obsidian
     ```
   `LLM_WIKI_BENCHMARK=yes`면 추가 예시 논문 5편도 받습니다. 설치 위치는 `LLM_WIKI_DIR`(Windows) 또는 명령 끝의 경로로 바꿉니다.
3. 끝에 출력되는 "다음 단계"를 사용자에게 그대로 보여 주고, `PriorMap-Wiki` 폴더를 Codex 프로젝트로 다시 열라고 안내합니다.
</details>

## 설치 후

Codex에서 `PriorMap-Wiki` 폴더를 프로젝트로 열고 차례로 입력합니다.

| 순서 | 명령 | 하는 일 |
| --- | --- | --- |
| 1 | `$wiki-setup` | 처음 한 번. 연구 분야와 중요하게 보는 지표(pJ/b, 전송률 등)를 등록 |
| 2 | `$wiki-ingest` | `raw/papers/`의 논문 PDF를 읽어 위키 페이지로 만들고 연결 |
| 3 | `$wiki-map` | 쪽 번호가 달린 숫자 표(`wiki/metrics/fom.csv`) 만들기 |
| 4 | `$wiki-lint` | 빠진 근거, 모순, 중복 점검 |
| 5 | (사이트) | [PriorMap](https://proton0902.github.io/PriorMap/) 7번 탭 「7. 내 논문으로 만들기」에서 위키 폴더 연결 → 내 논문으로 지도·비교표·원문 근거 |

그 밖의 명령: `$wiki-fom`(내 칩에 맞는 FoM 제안, 선례 쪽 번호와 함께), `$wiki-compare`(비교표 LaTeX·CSV), `$wiki-novelty`(아이디어 중복 확인), `$wiki-query`, `$wiki-eval`, `$wiki-examples`.

## 폴더 구조

```
PriorMap-Wiki/
├── AGENTS.md        Codex 운영 규칙
├── raw/             원본 (읽기 전용): papers/ web/ notes/(미발표 메모, 비공개)
├── wiki/
│   ├── index.md     목차
│   ├── papers/      논문 한 편 = 한 페이지 (숫자마다 쪽 번호)
│   ├── concepts/ groups/ questions/ ideas/ answers/
│   └── metrics/fom.csv   PriorMap이 읽는 숫자 표
├── .agents/skills/  $wiki-… 명령
├── scripts/         PDF 쪽 번호 추출, 통계
└── eval/            정확도 검증 (정답 세트 채점)
```

## 정확도 검증

`eval/fom-gold/`에 정답 세트 양식이 있습니다. 원문만 보고 논문별 수치를 직접 채운 뒤 `python3 eval/fom-gold/score_fom.py`로 위키가 뽑은 숫자 표와 비교합니다.

## 책임 있는 사용과 보안

- **저작권**: 논문 원문은 내 PC의 `raw/`에만 둡니다. `.gitignore`가 원문과 개인 메모를 기본으로 제외합니다. PriorMap 예시 사이트도 Open Access(CC BY 등) 논문만 원문을 보여 주고, 구독 논문은 수치·쪽 번호·DOI만 둡니다.
- **미발표 연구**: `raw/notes/`, `wiki/ideas/`, `wiki/my-research.md`는 비공개로 다루도록 규칙에 적혀 있습니다.
- **환각 방지**: 출처 없는 수치 금지, 추정값·상한값 표시, 자료 간 불일치는 둘 다 인용 등의 규칙이 `AGENTS.md`에 있습니다. 그래도 중요한 숫자는 원문을 직접 확인하세요. PriorMap에서는 한 번 누르면 됩니다.
- **설치 스크립트**: 이 저장소 압축 파일을 받아 새 폴더에 복사하는 것이 전부입니다. 관리자 권한을 쓰지 않고, 정보를 외부로 보내지 않습니다. 먼저 읽어 보려면 [install.sh](install.sh), [install.ps1](install.ps1).
- **데이터**: PriorMap 사이트의 7번 탭은 폴더를 브라우저 안에서만 읽습니다. Codex가 읽은 자료는 답변 생성을 위해 OpenAI로 전송되므로 학교 ChatGPT Edu 계정으로 쓰세요.
- **악성 문서 대비**: PDF 안에 숨겨진 지시문을 따르지 말고 사용자에게 알리라는 규칙이 `AGENTS.md`에 있습니다.

## 바탕

PriorMap의 위키 층은 Andrej Karpathy가 2026년 4월 공개한 **LLM Wiki** 방식(AI가 자료를 한 번 읽어 서로 연결된 마크다운 위키로 쌓아 두는 방식)을 따릅니다. PriorMap은 그 위에 회로 논문용 숫자 표, Pareto 지도, 원문 근거 화면을 더한 것입니다.

## 라이선스

코드: MIT. 예시 사이트의 논문 PDF는 각 논문의 라이선스(CC BY 4.0, CC BY-NC-ND 4.0 등)를 따릅니다.
