# PriorMap 검증 기록 (예시 데이터 HBC, 2026-12-13 기준)

PriorMap은 "AI가 맞혔다"고 주장하지 않고, 칸마다 근거 종류를 나누고 사람이 꼭 검증할 칸을 골라 보여 줍니다. 이 문서는 보고서와 사이트의 검증 숫자 원본입니다.

## 1. 칸 분류 (24편 × 9개 지표 = 216칸)

9개 지표: 공정, 전송률, TX·RX·TRX pJ/b, 전력, 반송파, 변조, 면적. `fom.csv`의 근거 열로 기계적으로 분류했습니다(계산 = `계산:`, 추정·상한 = `추정`/`상한`, 확인 = `확인 필요`).

| 논문 | 원문 그대로 | 계산 * | 추정·상한 † | 확인 필요 ? | 빈칸 |
| --- | --- | --- | --- | --- | --- |
| J. Li, JSSC 2024 | 5 | 1 |  |  | 3 |
| W. Saadeh, JSSC Oct. 2017 | 5 | 2 |  |  | 2 |
| W. Saadeh, JSSC Mar. 2017 | 5 | 1 |  |  | 3 |
| Y. Zhu, CICC 2025 | 5 | 1 |  |  | 3 |
| J. Bae, JSSC 2012 | 6 |  |  | 1 | 2 |
| H. Cho, JSSC 2016 | 5 |  |  |  | 4 |
| J. Jang, JSSC 2019 | 5 |  | 1 |  | 3 |
| J. Lee, ISSCC 2014 | 8 |  |  |  | 1 |
| S.-I. Cheon, JSSC 2026 | 4 |  |  |  | 5 |
| C. Lee, JSSC 2022 | 6 | 1 |  |  | 2 |
| B. Kim, A-SSCC 2021 | 7 |  |  |  | 2 |
| J. Ko, ESSCIRC 2022 | 9 |  |  |  |  |
| T. He, JSSC 2025 | 6 | 1 |  |  | 2 |
| S. Maity, JSSC 2019 | 6 |  | 1 |  | 2 |
| B. Chatterjee, ISSCC 2022 | 7 |  |  |  | 2 |
| S. Maity, JSSC 2021 | 4 | 1 |  | 1 | 3 |
| N. Modak, JSSC 2022 | 6 | 2 |  |  | 1 |
| A. Jiang, CICC 2026 | 5 |  |  | 1 | 3 |
| Y. Ray, OJ-SSCS 2026 | 5 |  |  |  | 4 |
| A. Li, CICC 2026 | 6 |  |  |  | 3 |
| J. Jang, JSSC 2020 | 5 |  |  | 1 | 3 |
| D. Lee, VLSI 2025 | 5 |  |  |  | 4 |
| J.-H. Lee, VLSI 2017 | 6 | 3 |  |  |  |
| Y. Jeon, VLSI 2019 | 6 | 3 |  |  |  |
| **합계** | **137** | **16** | **2** | **4** | **57** |

- 값이 있는 159칸 모두 `snip.json`에 쪽·단·줄 또는 Fig./Table 위치가 있습니다.
- 사람이 꼭 검증할 칸 = 계산 16 + 추정·상한 2 + 확인 필요 4 = **22칸** (값이 있는 159칸 중 14%).

## 2. 출판된 비교표와 대조: 인용 오류 7건

대조한 비교표 9개: T. He JSSC 2025 (p.9), A. Li CICC 2026 (p.4), A. Jiang CICC 2026 (p.4), Y. Ray OJ-SSCS 2026 (p.12), S. Maity JSSC 2019 (p.12), J. Jang JSSC 2020 (p.5), W. Saadeh JSSC 2017 (p.10), S. Maity JSSC 2021, N. Modak JSSC 2022.

| # | 인용된 칩 | 원 논문 값 | 다른 논문 비교표에 옮겨진 값 | 종류 |
| --- | --- | --- | --- | --- |
| 1 | BodyWire (S. Maity, JSSC 2019) TX | 93 µW, 3.1 pJ/b (p.12 Table I, AWG 기반 추정) | A. Li CICC 2026: 2600 µW, 34.9 pJ/b (p.4) | 값이 다름 |
| 2 | BodyWire 참고문헌 번호 | [4] | A. Jiang CICC 2026: "[6]"으로 적음 (p.4) | 번호 오기 |
| 3 | Sub-µWRComm (S. Maity, JSSC 2021) | 1 kb/s에서 TX 233.6 nW, RX 178 nW (p.11) | Y. Ray OJ-SSCS 2026: RX 8.9 pJ/b, 1 kb/s 전력을 20 kb/s로 나눔 (p.12) | 조건 섞음 |
| 4 | Sub-µWRComm | 위와 같음 | A. Li CICC 2026: TX 2.47 µW, RX 1.4 µW (p.4) | 원문 1 kb/s 값과 다름 |
| 5 | EQS Res-HBC (N. Modak, JSSC 2022) | 20 kb/s에서 RX 72 nW (p.12) | A. Li CICC 2026: RX 72 µW (p.4), 학회판과 저널판을 한 칸에 합침 | 1,000배 + 판 혼합 |
| 6 | H. Cho ISSCC 2015 | 학회판 TX 전력 | S. Maity JSSC 2019: 2.6 mW (p.12) / J. Jang JSSC 2020: 1.7 mW (p.5) | 인용한 논문끼리 다름 |
| 7 | 여러 칩 (환산값) | 예: J. Lee ISSCC 2014 TX 31 pJ/b | A. Jiang CICC 2026: 3 V·4 pF로 환산해 46, 283 pJ/b 등 (p.4) | 정의가 달라 직접 비교 불가 |

일치한 인용: J. Lee ISSCC 2014, J. Bae JSSC 2012, J. Ko ESSCIRC 2022, B. Chatterjee ISSCC 2022는 여러 논문이 같은 값으로 옮겼습니다. 오류를 비난하려는 것이 아니라, 손으로 옮기는 비교표에서 이런 일이 흔하다는 근거입니다.

## 3. 비교표 양식 차이 (지표를 셀 수 있는 8개 표)

| 비교표 | 9개 지표 중 있는 것 | 빠진 것 |
| --- | --- | --- |
| T. He, JSSC 2025 | 5 | TX pJ/b, TRX pJ/b, 반송파, 면적 |
| A. Li, CICC 2026 | 8 | TRX pJ/b |
| A. Jiang, CICC 2026 (TX만) | 7 | RX pJ/b, TRX pJ/b |
| Y. Ray, OJ-SSCS 2026 (RX만) | 7 | TX pJ/b, TRX pJ/b |
| S. Maity, JSSC 2019 | 7 | TRX pJ/b, 반송파 |
| J. Jang, JSSC 2020 | 6 | TX·RX pJ/b 구분 없음, 면적 |
| J.-H. Lee, VLSI 2017 (Table I) | 6 | TX·RX pJ/b(TRX만), 대역 |
| Y. Jeon, VLSI 2019 (Fig.8) | 7 | TRX pJ/b, 면적 |
| **평균** | **6.6** | 행 구성이 같은 표 없음. 한 표의 칩 수 6~8개, 24개를 모두 담은 표 없음 |

지표를 "있음"으로 셀지는 사람이 판단했습니다(표본 8개).

## 4. 논문 자체 오류 2건과 PriorMap의 처리

원문을 대조하다 한 논문 안에서 값이 서로 다르게 적힌 사례를 찾았습니다. PriorMap이 잘못 계산한 것이 아니라 논문에 적힌 값이 엇갈린 경우로, 어느 값을 썼는지와 근거를 위키에 남겼습니다.

| 논문 | 논문에 적힌 내용 | PriorMap 처리 (근거) |
| --- | --- | --- |
| J. Jang, JSSC 2020 | 본문은 65 nm, 84 Mb/s, 136 pJ/b, p.5 Table I은 180 nm, 105 Mb/s, 90 pJ/b로 서로 다름 | Table I 값 105 Mb/s, 90 pJ/b 사용(T. He JSSC 2025가 인용한 값). 공정은 본문 65 nm와 표 180 nm가 달라 확인 필요(?) |
| W. Saadeh, JSSC Oct. 2017 | 제목에 1.1 mW만 적혀 송수신 전체 전력처럼 읽힘 | p.10 Fig.25: TX 0.87 mW, RX 1.1 mW → TX 435, RX 550 pJ/b (계산 *) |
