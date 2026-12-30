# PriorMap 검증 기록 (예시 데이터 HBC, 2026-12-28 기준)

PriorMap은 "AI가 맞혔다"고 주장하지 않고, 칸마다 근거 종류를 나누고 우선 검증할 칸을 골라 보여 줍니다. 이 문서는 보고서와 사이트의 검증 숫자 원본입니다.

## 1. 칸 분류 (24편 × 9개 지표 = 216칸)

9개 지표: 공정, 전송률, TX·RX·TRX pJ/b, 전력, 반송파, 변조, 면적. `fom.csv`의 근거 열로 기계적으로 분류했습니다(계산 = `계산:`, 추정·상한 = `추정`/`상한`, 확인 = `확인 필요`). `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없는 칸입니다(다른 논문의 표에서 가져온 값, 범위(TX·RX·TRX) 해석이 엇갈리는 값 포함). 유효숫자만 다른 경우는 넣지 않았습니다.

| 논문 | 원문 그대로 | 계산 * | 추정·상한 † | 확인 필요 ? | 빈칸 |
| --- | --- | --- | --- | --- | --- |
| J. Li, JSSC 2024 | 5 | 1 |  |  | 3 |
| W. Saadeh, JSSC Oct. 2017 | 5 | 2 |  |  | 2 |
| W. Saadeh, JSSC Mar. 2017 | 5 | 1 |  |  | 3 |
| Y. Zhu, CICC 2025 | 5 | 1 |  |  | 3 |
| J. Bae, JSSC 2012 | 7 |  |  |  | 2 |
| H. Cho, JSSC 2016 | 4 |  |  | 1 | 4 |
| J. Jang, JSSC 2019 | 5 |  | 1 |  | 3 |
| J. Lee, ISSCC 2014 | 7 |  |  | 1 | 1 |
| S.-I. Cheon, JSSC 2026 | 4 |  |  |  | 5 |
| C. Lee, JSSC 2022 | 6 | 1 |  |  | 2 |
| B. Kim, A-SSCC 2021 | 7 |  |  |  | 2 |
| J. Ko, ESSCIRC 2022 | 9 |  |  |  |  |
| T. He, JSSC 2025 | 6 | 1 |  |  | 2 |
| S. Maity, JSSC 2019 | 5 |  | 2 |  | 2 |
| B. Chatterjee, ISSCC 2022 | 7 |  |  |  | 2 |
| S. Maity, JSSC 2021 | 5 | 1 |  |  | 3 |
| N. Modak, JSSC 2022 | 6 | 2 |  |  | 1 |
| A. Jiang, CICC 2026 | 5 |  |  | 1 | 3 |
| Y. Ray, OJ-SSCS 2026 | 5 |  |  |  | 4 |
| A. Li, CICC 2026 | 5 |  |  | 1 | 3 |
| J. Jang, JSSC 2020 | 3 |  |  | 3 | 3 |
| D. Lee, VLSI 2025 | 5 |  |  |  | 4 |
| J.-H. Lee, VLSI 2017 | 6 | 3 |  |  |  |
| Y. Jeon, VLSI 2019 | 6 | 3 |  |  |  |
| **합계** | **133** | **16** | **3** | **7** | **57** |

- 값이 있는 159칸 모두 `snip.json`에 쪽·단·줄 또는 Fig./Table 위치가 있습니다.
- 우선 검증할 칸 = 계산 16 + 추정·상한 3 + 확인 필요 7 = **26칸** (값이 있는 159칸 중 16%).
- 나머지 133칸도 AI가 옮긴 값이고 맞고 틀림을 따로 채점하지 않았습니다. 26칸은 먼저 볼 순서이지, 나머지를 보지 않아도 된다는 뜻이 아닙니다.

확인 필요 7칸:

| 논문 | 지표 | 이유 |
| --- | --- | --- |
| J. Jang, JSSC 2020 | 공정 | p.1 본문 65 nm, p.5 Table I 180 nm |
| J. Jang, JSSC 2020 | 전송률 | p.4 본문 84 Mb/s, Table I 105 Mb/s |
| J. Jang, JSSC 2020 | TRX pJ/b | p.4 본문 136, Table I 90. 90은 RX 9.4 mW ÷ 105 Mb/s와 같아 수신기만의 값일 수 있음 |
| A. Li, CICC 2026 | TX pJ/b | 초록 0.84, 본문 0.85, 제목 2.2 |
| H. Cho, JSSC 2016 | TRX pJ/b | 제목의 79를 TRX로 두었으나 Y. Jeon VLSI 2019 비교표는 RX 79(6.3 mW), J.-H. Lee VLSI 2017 비교표는 TX·RX 합 100–111로 적음 |
| J. Lee, ISSCC 2014 | 반송파·대역 | 본문에 숫자가 없어 Y. Jeon VLSI 2019 비교표에서 가져옴(40–80 MHz). J. Jang JSSC 2020 비교표는 40–120 MHz |
| A. Jiang, CICC 2026 | 반송파·대역 | 원문의 20 MHz는 동기 클록 주파수로만 적힘 |

**2026-12-28 재집계**: 예전에는 `확인 필요`의 뜻이 문서마다 달랐습니다(137 / 16 / 2 / 4, 22칸). 뜻을 위와 같이 하나로 정하고 발췌 이미지를 다시 봤습니다. J. Bae 2012 반송파와 S. Maity 2021 변조는 본문에 그대로 적혀 있어 표시를 뗐고, S. Maity 2019 TRX 6.3은 추정값이 들어 있어 †로 바꿨고, 위 표의 5칸(공정과 A. Jiang 외)을 새로 표시했습니다.

## 2. 출판된 비교표와 대조: 원문과 어긋난 인용 4건

대조한 비교표 9개: T. He JSSC 2025 (p.9), A. Li CICC 2026 (p.4), A. Jiang CICC 2026 (p.4), Y. Ray OJ-SSCS 2026 (p.12), S. Maity JSSC 2019 (p.12), J. Jang JSSC 2020 (p.5), W. Saadeh JSSC 2017 (p.10), S. Maity JSSC 2021, N. Modak JSSC 2022.

| # | 인용된 칩 | 원 논문 값 | 다른 논문 비교표에 옮겨진 값 | 종류 |
| --- | --- | --- | --- | --- |
| 1 | BodyWire (S. Maity, JSSC 2019) TX | 93 µW, 3.1 pJ/b (p.12 Table I, AWG 기반 추정) | A. Li CICC 2026: 2600 µW, 34.9 pJ/b (p.4) | 값이 다름 |
| 2 | BodyWire 참고문헌 번호 | [4] | A. Jiang CICC 2026: "[6]"으로 적음 (p.4) | 번호 오기 |
| 3 | Sub-µWRComm (S. Maity, JSSC 2021) | 1 kb/s에서 TX 233.6 nW, RX 178 nW (p.11) | Y. Ray OJ-SSCS 2026: RX 8.9 pJ/b, 1 kb/s 전력을 20 kb/s로 나눔 (p.12) | 조건 섞음 |
| 4 | EQS Res-HBC (N. Modak, JSSC 2022) | 20 kb/s에서 RX 72 nW (p.12) | A. Li CICC 2026: RX 72 µW (p.4), 학회판과 저널판을 한 칸에 합침 | 1,000배 + 판 혼합 |

4건 = 값이 다름 2(#1, #4), 조건이 다름 1(#3), 참고문헌 번호 오기 1(#2).

**처음에 넣었다가 뺀 3건** (2026-12-28)

- Sub-µWRComm (S. Maity, JSSC 2021)의 TX 2.47 µW, RX 1.4 µW (A. Li CICC 2026 p.4): 원문 1 kb/s 값(233.6 nW, 178 nW)과 다르지만, 이 칩은 1–10 kb/s로 동작하므로 더 높은 전송률의 값일 수 있습니다. 원문에서 확인하기 전까지 세지 않습니다.
- H. Cho ISSCC 2015 TX 전력: S. Maity JSSC 2019는 2.6 mW, J. Jang JSSC 2020은 1.7 mW로 적어 인용끼리 다르다고 봤습니다. 그런데 J.-H. Lee VLSI 2017과 Y. Jeon VLSI 2019 비교표는 1.7–2.6 mW로 적습니다. 범위의 양 끝을 하나씩 옮긴 것으로 보여 뺐습니다.
- A. Jiang CICC 2026의 환산값: 3 V·4 pF 조건으로 환산했다고 밝힌 값이라 오류가 아닙니다. 다만 원문 pJ/b와 그대로 비교하면 안 됩니다.

일치한 인용: J. Lee ISSCC 2014, J. Bae JSSC 2012, J. Ko ESSCIRC 2022, B. Chatterjee ISSCC 2022는 여러 논문이 같은 값으로 옮겼습니다. 남의 논문을 비난하려는 것이 아니라, 손으로 옮기는 비교표에서 이런 일이 생긴다는 근거입니다.

## 3. 비교표 양식 차이 (논문 24편의 비교표 24개)

논문마다 통신 성능을 비교한 표 하나씩, 모두 24개를 골라 PriorMap의 9개 지표 중 몇 개가 있는지 셌습니다. "칩 수"는 그 표가 비교한 논문 수(그 논문 자신 포함)입니다.

**세는 기준**

- 행 제목이 따로 없어도 값이 표 안에 적혀 있으면 "있음"입니다. 일부 칩만 값이 있어도 셉니다.
- TX·RX 구분 없이 한 줄로 적힌 pJ/b는 1개로 셉니다(아래 표의 "TX·RX pJ/b 구분 없음").
- TX나 RX의 소비 전력이 있으면 "전력" 1개로 셉니다. 전달 전력(무선 전력 전송)이나 센서 회로만의 전력은 세지 않습니다.
- 반송파는 통신 주파수·대역만 셉니다. 전력 전송 주파수는 세지 않습니다.

| 논문 | 비교표 위치 | 칩 수 | 9개 지표 중 있는 것 | 빠진 것 |
| --- | --- | --- | --- | --- |
| J. Li, JSSC 2024 | p.9 Table I | 6 | 3 | TX·RX·TRX pJ/b, 전력, 반송파, 면적 |
| W. Saadeh, JSSC Oct. 2017 | p.11 Table II | 6 | 7 | TX·RX pJ/b 구분 없음 |
| W. Saadeh, JSSC Mar. 2017 | p.10 Table I | 7 | 7 | TX·RX pJ/b 구분 없음 |
| Y. Zhu, CICC 2025 | p.2 Fig.6 | 6 | 3 | TX·RX·TRX pJ/b, 반송파, 변조, 면적 |
| J. Bae, JSSC 2012 | p.11 Table II | 4 | 6 | TX·RX pJ/b 구분 없음, 면적 |
| H. Cho, JSSC 2016 | p.7 Table I | 9 | 6 | TX·RX pJ/b 구분 없음, 면적 |
| J. Jang, JSSC 2019 (TX만) | p.5 Table I | 6 | 6 | RX pJ/b, TRX pJ/b, 면적 |
| J. Lee, ISSCC 2014 | p.2 Fig.30.7.6 | 5 | 6 | TRX pJ/b, 반송파, 면적 |
| S.-I. Cheon, JSSC 2026 | p.9 Table I | 7 | 5 | TRX pJ/b, 전력, 반송파, 면적 |
| C. Lee, JSSC 2022 | p.13 Table II | 5 | 7 | TX·RX pJ/b 구분 없음 |
| B. Kim, A-SSCC 2021 | p.2 Fig.6 | 5 | 6 | TRX pJ/b, 반송파, 면적 |
| J. Ko, ESSCIRC 2022 | p.4 Table I | 6 | 7 | 전력, 반송파 |
| T. He, JSSC 2025 | p.9 Table I | 8 | 5 | TX pJ/b, TRX pJ/b, 반송파, 면적 |
| S. Maity, JSSC 2019 | p.12 Table I | 6 | 7 | TRX pJ/b, 반송파 |
| B. Chatterjee, ISSCC 2022 | p.2 Fig.16.6.6 | 7 | 7 | TRX pJ/b, 면적 |
| S. Maity, JSSC 2021 | p.11 Table II | 6 | 6 | TX·RX·TRX pJ/b |
| N. Modak, JSSC 2022 | p.11 Table I | 9 | 5 | TX·RX·TRX pJ/b, 면적 |
| A. Jiang, CICC 2026 (TX만) | p.4 Fig.7 | 8 | 7 | RX pJ/b, TRX pJ/b |
| Y. Ray, OJ-SSCS 2026 (RX만) | p.12 Fig.20 | 9 | 7 | TX pJ/b, TRX pJ/b |
| A. Li, CICC 2026 | p.4 Table 1 | 6 | 8 | TRX pJ/b |
| J. Jang, JSSC 2020 | p.5 Table I | 5 | 6 | TX·RX pJ/b 구분 없음, 면적 |
| D. Lee, VLSI 2025 | p.3 Table I | 5 | 5 | TRX pJ/b, 전력, 반송파, 면적 |
| J.-H. Lee, VLSI 2017 | p.2 Table I | 3 | 6 | TX·RX pJ/b 구분 없음, 반송파 |
| Y. Jeon, VLSI 2019 | p.2 Fig.8 | 5 | 7 | TRX pJ/b, 면적 |
| **평균** | | 3~9 | **6.0** (145 ÷ 24) | 최소 3, 최대 8. 9개를 모두 담은 표 없음 |

지표별로 보면 공정 24, 전송률 24, TX pJ/b 11, RX pJ/b 11, TRX pJ/b 8, 전력 20, 반송파 14, 변조 23, 면적 10개 표에 있습니다. 행 구성이 완전히 같은 표는 없었고, 칩 24개를 모두 담은 표도 없었습니다.

**2026-12-30 다시 셈**: 전에는 8개 표만 세어 평균 6.6개라고 적었습니다. 그 8개를 고른 기준이 기록에 없어 24편 전체로 넓혔습니다. 먼저 센 8개의 값은 바뀌지 않았습니다.

## 4. 원문 대조로 표시하거나 바로잡은 3편

| 논문 | 무엇이 문제였나 | PriorMap 처리 (근거) |
| --- | --- | --- |
| J. Jang, JSSC 2020 | 논문 안에서 값이 엇갈림: 본문은 65 nm, 84 Mb/s, 136 pJ/b, p.5 Table I은 180 nm, 105 Mb/s, 90 pJ/b | Table I 값 사용(T. He JSSC 2025가 인용한 값), 세 칸 모두 확인 필요(?) |
| A. Li, CICC 2026 | 논문 안에서 값이 엇갈림: TX 초록 0.84, 본문 0.85, 제목 2.2 pJ/b | 초록의 TX 값 0.84 사용, 확인 필요(?) |
| W. Saadeh, JSSC Oct. 2017 | 제목의 1.1 mW를 처음에 송수신 전체 전력으로 잘못 읽음(PriorMap의 실수) | 비교표 대조에서 발견. p.10 Fig.25: TX 0.87 mW, RX 1.1 mW → TX 435, RX 550 pJ/b (계산 *)로 고침 |
