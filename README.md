# PriorMap: AI가 원문 쪽까지 짚어 주는 반도체 회로 선행연구 지도

**AI가 정리한 논문 숫자를, 사람이 한 번의 클릭으로 원문에서 확인할 수 있게 해 주는 선행연구 지도입니다.**

- 예시 사이트: **https://proton0902.github.io/PriorMap/** (인체 통신 칩 논문 52편, 지도·비교표 24편)
- 설치 안내: https://proton0902.github.io/PriorMap/install.html

## 어떤 문제를 푸나요?

반도체 칩을 연구하는 대학원생은 새 칩을 발표할 때, 이미 발표된 칩 수십 개와 성능을 한 표(비교표, Comparison Table)로 비교해야 합니다. 이 표는 논문 심사자가 가장 먼저 보는 부분입니다.

그런데 이 표를 만들기가 어렵습니다.

- 논문마다 성능을 재는 기준이 다릅니다. 예를 들어 "1비트를 보내는 데 드는 에너지"를 어떤 논문은 보내는 회로(송신기)만, 어떤 논문은 받는 회로(수신기)만, 어떤 논문은 전체를 재서 보고합니다. 같은 숫자처럼 보여도 그대로 비교하면 순위가 뒤집힙니다.
- 숫자가 본문, 표, 그림 속 원그래프 등 여기저기 흩어져 있어, 수십 편을 직접 읽고 찾는 데 며칠이 걸립니다.
- 일반 AI 채팅에 논문을 넣고 물으면 빠르지만, 숫자가 어디서 왔는지 확인하기 어렵고 기준을 섞거나 없는 숫자를 지어내기도 합니다.

## PriorMap은 이렇게 합니다

| 단계 | 누가 | 하는 일 |
| --- | --- | --- |
| 1. 정리 | AI (학교 ChatGPT Edu 계정의 Codex) | 논문 PDF를 읽어 논문마다 정리 문서를 만들고, 숫자 하나하나에 **원문 쪽 번호**와 **무엇을 잰 값인지**를 붙입니다. |
| 2. 그리기 | PriorMap 사이트 | 그 숫자로 비교표와 성능 지도(가장 좋은 칩들의 경계선, 이 논문들 중 아무도 보고하지 않은 영역)를 그립니다. |
| 3. 확인 | 사람 | 어떤 숫자든 누르면 원문의 그 쪽이 형광펜과 함께 열립니다(구독 논문은 숫자 부분 발췌 이미지). AI가 정리한 숫자를 그 자리에서 검증합니다. |

정리 방식은 OpenAI 공동창업자 Andrej Karpathy가 2026년 4월 공개한 **LLM Wiki** 방식(AI가 자료를 한 번 읽어 서로 연결된 문서 모음으로 쌓아 두는 방식)을 따릅니다. PriorMap은 그 위에 회로 논문용 숫자 표, 성능 지도, 원문 근거 화면을 더했습니다.

<details><summary>회로 연구자를 위한 설명</summary>

ISSCC·JSSC 같은 반도체 회로 학회·학술지 논문의 Comparison Table에서, TX/RX/TRX pJ/b 범위, 측정값과 추정값, 본문·표·그림에 흩어진 숫자를 구분해 정리합니다. Pareto frontier와 Research Gap, 맞춤 FoM 정렬, 회로 기법별 그림 찾기를 제공합니다.
</details>

## 예시 사이트에서 볼 수 있는 것

| 탭 | 보는 것 |
| --- | --- |
| 1. Pareto Frontier · Research Gap | 전송률 대 pJ/b 지도. 가장 좋은 칩들을 잇는 **Pareto frontier(실선)**, 내가 노리는 영역을 그리면 그 안에 보고된 설계가 없을 때 초록색 **"✓ Research Gap 확인"** |
| 2. Comparison Table | 24편을 한 기준(TX 송신기 · RX 수신기 · TRX 전체)으로 맞춘 비교표, 맞춤 FoM 정렬 |
| 3. Knowledge Graph | 논문 52 · 개념 28 · 연구 그룹 8이 서로 연결된 그래프 |
| 4. 회로 기법 찾기 | 회로 블록(등화기, 클록 복원 등)별로 논문 그림 찾기 |
| 5. 전체 논문 목록 | 52편 목록, 분류와 주요 수치 |
| 6. 질의응답 예시 | 여러 논문을 가로지르는 조사형 질문과 쪽 번호가 달린 답 |
| 7. 내 논문으로 만들기 | 내 위키 폴더를 연결하면 위 화면이 내 논문으로 그려짐 |

지도의 점 옆 표시: **\*** AI 계산값(두 숫자를 나누거나 더함) · **†** 추정·상한값 · **?** 원문 안에서 값이 엇갈려 확인 필요. 모두 Pareto frontier에 포함하되, 사람이 확인해야 할 값임을 한눈에 알 수 있게 했습니다.

### 예시 데이터 검증 숫자 (2026-12-13)

| 항목 | 숫자 |
| --- | --- |
| 지도·비교표 칸 | 24편 × 9개 지표 = 216칸 |
| 원문 그대로인 값 | 137칸 (값 있는 159칸 중 86%) |
| AI 계산 * / 추정 † / 확인 필요 ? | 16 / 2 / 4칸 → 사람이 확인할 칸 22칸(14%) |
| 논문에 없어 비워 둔 칸 | 57칸 (지어내지 않음) |
| 구독 논문 숫자 발췌 이미지 | 183장 (전체 PDF는 공개하지 않음) |
| 출판 논문 비교표의 인용 오류 발견 (비교표 숫자 ≠ 원문 숫자) | 7건 (예: 72 nW를 72 µW로 옮긴 1000배 차이) |
| 원 논문 비교표 8개가 담은 지표 | 9개 중 평균 약 6.6개, 행 구성이 같은 표 없음 |

## AI는 어떻게 쓰고, 안전한가요?

- **계정**: 학교 ChatGPT Edu 계정으로 로그인한 Codex를 씁니다. 별도 API 키나 유료 서비스가 필요 없습니다.
- **환각 방지**: 출처(쪽 번호) 없는 숫자는 적지 않고(근거 없으면 빈칸), 계산값·추정값·확인 필요 값은 *·†·?로 따로 표시하도록 규칙(`AGENTS.md`)이 정해져 있습니다. 사이트에서는 숫자마다 원문 쪽이 열리므로 사람이 바로 검증할 수 있습니다.
- **데이터**: 논문 원문과 정리 문서는 내 컴퓨터 폴더에만 있습니다. 사이트는 그 폴더를 브라우저 안에서만 읽고 서버로 올리지 않습니다. Codex가 읽은 내용은 답변 생성을 위해 OpenAI로 전송되므로 학교 계정으로만 쓰세요.
- **저작권**: 내 컴퓨터에서 혼자 쓸 때는 내 PDF 전체가 그대로 열립니다. 누구나 보는 공개 예시 사이트에서만 저작권을 지키기 위해, 재배포가 허용된 공개 논문(Open Access)만 원문 전체를 보여 주고 구독 논문은 숫자·쪽 번호·논문 주소(DOI)와 숫자가 적힌 부분의 작은 발췌만 보여 줍니다.
- **재현**: 설치 명령 한 줄로 누구나 같은 환경을 만들 수 있고, 예시 논문도 함께 받을 수 있습니다.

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
└── eval/            정확도 검증 (선택: 정답 세트 채점)
```

## 검증 결과 (예시 데이터, 2026-12-13)

PriorMap은 "AI가 맞혔다"고 주장하지 않고, **사람이 어느 칸을 확인해야 하는지**를 숫자로 보여 줍니다.

| 항목 | 결과 |
| --- | --- |
| 지도·비교표 | 24편 × 9개 지표 = 216칸 |
| 원문에 그대로 있는 값 | 137칸. 값이 있는 159칸 모두 쪽·단·줄 또는 Fig./Table 번호가 붙음 |
| 사람이 꼭 검증할 칸 | 22칸 (값이 있는 159칸 중 14%): 계산 16 · 추정·상한 2 · 원문 안에서 값이 엇갈림 4. 지도에 \* † ? 로 표시 |
| 논문에 없는 값 | 57칸: 지어내지 않고 빈칸 |
| 원 논문 비교표와 대조 | 지표를 셀 수 있는 비교표 8개가 9개 지표 중 평균 6.6개만 담았고 행 구성이 모두 달랐음. 24개 칩을 모두 담은 표는 없음 |
| 출판 논문 비교표의 인용 오류 | 출판된 비교표 9개를 원문과 대조해 비교표 숫자가 원문과 다른 경우 7건 (예: 수신 전력 72 nW → 72 µW, 1,000배) |
| 논문 자체 오류 | 대조 과정에서 한 논문 안의 값이 서로 다른 사례 2건(본문·표 불일치, 제목 전력의 범위)을 찾아 표에 반영하고 위키에 근거를 남김 |

칸별·논문별 분류, 인용 오류 7건, 비교표 8개의 지표 수, 논문 자체 오류 2건의 처리는 [검증 기록](docs/demo/hbc/eval/verification.md)에 있습니다.

내 논문으로 따로 검증하고 싶다면 `eval/fom-gold/`의 정답 세트 양식을 쓸 수 있습니다(선택). 원문만 보고 수치를 채운 뒤 `python3 eval/fom-gold/score_fom.py`로 위키가 뽑은 숫자 표와 비교합니다.

## 책임 있는 사용과 보안

- **저작권**: 논문 원문은 내 PC의 `raw/`에만 둡니다. `.gitignore`가 원문과 개인 메모를 기본으로 제외합니다. 공개 예시 사이트는 저작권을 지키기 위해 Open Access(CC BY 등) 논문만 원문 전체를 보여 주고, 구독 논문은 수치·쪽 번호·DOI와 숫자가 적힌 줄·그림 부분만 잘라 낸 발췌(인용, 출처 표기)를 둡니다.
- **미발표 연구**: `raw/notes/`, `wiki/ideas/`, `wiki/my-research.md`는 비공개로 다루도록 규칙에 적혀 있습니다.
- **환각 방지**: 출처 없는 수치 금지, 추정값·상한값 표시, 자료 간 불일치는 둘 다 인용 등의 규칙이 `AGENTS.md`에 있습니다. 그래도 중요한 숫자는 원문을 직접 확인하세요. PriorMap에서는 한 번 누르면 됩니다.
- **설치 스크립트**: 이 저장소 압축 파일을 받아 새 폴더에 복사하는 것이 전부입니다. 관리자 권한을 쓰지 않고, 정보를 외부로 보내지 않습니다. 먼저 읽어 보려면 [install.sh](install.sh), [install.ps1](install.ps1).
- **데이터**: PriorMap 사이트의 7번 탭은 폴더를 브라우저 안에서만 읽습니다. Codex가 읽은 자료는 답변 생성을 위해 OpenAI로 전송되므로 학교 ChatGPT Edu 계정으로 쓰세요.
- **악성 문서 대비**: PDF 안에 숨겨진 지시문을 따르지 말고 사용자에게 알리라는 규칙이 `AGENTS.md`에 있습니다.

## 라이선스

코드: MIT. 예시 사이트의 논문 PDF는 각 논문의 라이선스(CC BY 4.0, CC BY-NC-ND 4.0 등)를 따릅니다.
