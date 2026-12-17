---
name: wiki-map
description: 위키의 논문 수치로 PriorMap(근거 쪽수가 달린 FoM 비교표 CSV)을 만든다. "PriorMap 만들어줘", "FoM 지도 그려줘", "연구 빈칸 찾아줘", "Pareto 그려줘"라고 할 때 사용.
---

# PriorMap: 근거가 달린 FoM 표와 지도

결과물은 `wiki/metrics/fom.csv` 하나다. 이 파일을 PriorMap(`https://proton0902.github.io/PriorMap/`의 「7. 내 논문으로 만들기」)에서 열면 비교표, Pareto Frontier, 원문 쪽 나란히 보기가 된다. PDF와 수치는 사용자 컴퓨터 밖으로 나가지 않는다.

## 절차
1. 범위와 지표를 정한다. 지표는 `AGENTS.md` 9장의 "꼭 기록할 수치 지표"를 기본으로 하고, 사용자에게 4~6개를 확인받는다. 회로 송수신기라면 기본값: 공정(nm), 전송률(b/s), 비트당 에너지(pJ/b, TX/RX/TRX 분리), 전력(µW, 범위 표시), 변조, 반송파, 면적(mm²).
2. 각 논문 페이지의 "주요 수치"에서 값을 모은다. 비었거나 `확인 필요`면 `python3 scripts/pdf_pages.py <pdf>`로 원문을 쪽 단위로 열어 찾는다.
3. **모든 칸에 근거를 쓴다.** `p.7`, `p.7 Fig.14`, `p.9 Table I` 형식. 규칙:
   - 원문 숫자 그대로면 쪽 번호만.
   - 두 값을 나눠 만든 값이면 `계산: 18 µW ÷ 100 kb/s (p.7; p.10)`.
   - 그림 안에만 있어 글자로 확인 못 하면 값은 비우고 `확인 필요 (p.7 Fig.14)`.
   - 같은 논문 안에서 값이 다르면(제목·초록·본문) `note`에 셋 다 쓰고, 표에는 정의가 분명한 값을 넣는다.
4. **pJ/b는 범위를 나눠 적는다.** `e_tx`(송신기만), `e_rx`(수신기만), `e_trx`(송수신기 전체 또는 시스템 전체). 범위를 모르면 넣지 말고 `note`에 "범위 불명"이라고 쓴다. 제목의 숫자를 그대로 TX 열에 넣지 않는다.
5. 아래 열 이름으로 저장한다(UTF-8, 첫 줄 머리). 없는 값은 빈칸.
   `id,short,cite,title,venue,year,group,doi,access,pdf,process_nm,process_src,rate_bps,rate_src,e_tx,e_tx_src,e_rx,e_rx_src,e_trx,e_trx_src,power_uW,power_scope,power_src,carrier,carrier_src,modulation,mod_src,area_mm2,area_src,note`
   - `cite`는 지도와 표에 붙는 이름표: `첫 저자 이니셜. 성, 학회 연도` (예: `J. Li, JSSC 2024`, et al.은 쓰지 않음). 원문 첫 쪽의 저자 줄에서 옮긴다.
   - `rate_bps`는 b/s 숫자(10 Mb/s → 10000000), `power_uW`는 µW 숫자.
   - `pdf`에는 `raw/papers/` 안의 파일 이름만 쓴다. PriorMap에서 그 폴더를 연결하면 칸을 누를 때 그 쪽이 열린다.
   - `group`은 짧은 영문 키(예: `sen`). 지도의 색이 그룹별로 고정된다.
6. 저장 뒤 사용자에게 알려 준다: 논문 수, `확인 필요` 칸 수, 범위가 섞인 논문 수, 그리고 "PriorMap(https://proton0902.github.io/PriorMap/) → 7. 내 논문으로 만들기 → 위키 폴더 연결".
7. 빈칸 질문("~ 이상, ~ 이하인 설계 있어?")에는 표에서 직접 세어 답하고, `wiki/answers/`에 저장한다. "보고하지 않음"과 "아무도 못 함"을 구분해 쓴다.
8. `wiki/log.md`에 `- 날짜 | map | 주제 | 논문 N편 × 지표 M개, 확인 필요 K칸` 추가.

## 하지 말 것
- 쪽 번호 없는 숫자를 넣지 않는다.
- 구독 논문 PDF를 공개 저장소나 웹에 올리라고 제안하지 않는다. 공유할 때는 수치와 DOI만.
- `my-research.md`의 내 연구 값은 사용자가 원할 때만 행으로 넣고, 공유 전에 다시 확인한다.
