---
type: paper
title: "A 50 Mb/s Full HBC TRX with Adaptive DFE and Variable-Interval 3x Oversampling CDR in 28nm CMOS"
year: 2022
venue: ESSCIRC
doi: 10.1109/ESSCIRC55480.2022.9911296
access: 구독
group: "[[groups/bkim]]"
tags: [paper, communication]
relation: prior-art
---
# Adaptive DFE HBC TRX (ESSCIRC 2022)

**J. Ko et al., ESSCIRC 2022** · **A 50 Mb/s Full HBC TRX with Adaptive DFE and Variable-Interval 3x Oversampling CDR in 28nm CMOS** · ESSCIRC 2022 · [doi:10.1109/ESSCIRC55480.2022.9911296](https://doi.org/10.1109/ESSCIRC55480.2022.9911296) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 28 nm | p.1 |
| 데이터 전송률 | 50 Mb/s | p.1 |
| 에너지/비트 · TX | 33.72 pJ/b | p.4 표 |
| 에너지/비트 · RX | 68.84 pJ/b | p.4 표 |
| 에너지/비트 · TRX/시스템 | 102.56 pJ/b | p.4 표 |
| 전력 (TRX) | 5100 µW | p.4 |
| 반송파/대역 | carrierless | p.1 |
| 변조 | NRZ | p.1 |
| 면적 | 0.036 mm² | p.4 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 움직이는 몸(0.75 cycle/s) 채널에서 측정.

## 관련 페이지
- [[concepts/cdr]]
- [[concepts/eq]]
- [[concepts/carrierless-broadband]]
- [[metrics/energy-per-bit]]
- [[groups/bkim]] : 소속 연구 그룹
