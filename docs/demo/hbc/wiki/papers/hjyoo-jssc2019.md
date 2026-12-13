---
type: paper
title: "A Four-Camera VGA-Resolution Capsule Endoscope System With 80-Mb/s Body Channel Communication Transceiver and Sub-Centimeter Range Capsule Localization"
year: 2019
venue: JSSC
doi: 10.1109/JSSC.2018.2873630
access: 구독
group: "[[groups/hjyoo]]"
tags: [paper, communication]
relation: prior-art
---
# Capsule endoscope BCC (JSSC 2019)

**J. Jang et al., JSSC 2019** · **A Four-Camera VGA-Resolution Capsule Endoscope System With 80-Mb/s Body Channel Communication Transceiver and Sub-Centimeter Range Capsule Localization** · JSSC 2019 · [doi:10.1109/JSSC.2018.2873630](https://doi.org/10.1109/JSSC.2018.2873630) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 80 Mb/s | p.4 |
| 에너지/비트 · TX | 12.5 pJ/b | 계산(상한): <1 mW ÷ 80 Mb/s (p.1) |
| 전력 (TX (<)) | 1000 µW | p.1 |
| 반송파/대역 | 40 + 160 MHz | p.4 |
| 변조 | QPSK (40 MHz) + BPSK (160 MHz) | p.4 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 사람이 원문 그림·표에서 확인해야 하는 칸이다.

> [!note] 비교할 때 주의
> TX 12.5 pJ/b는 "<1 mW"에서 나눈 상한입니다. 학회판(ISSCC'18 p.1)은 TX 0.8–1.7 mW와 22 pJ/b로 보고 → 지도에서는 빈 기호로 표시하고 Pareto frontier 계산에서 뺍니다.

## 관련 페이지
- [[concepts/injection-locking]]
- [[metrics/energy-per-bit]]
- [[groups/hjyoo]] : 소속 연구 그룹
