---
type: paper
title: "A 9.5-pJ/bit 40-Mbps Quasi-Static Body Channel Transceiver With Compact Adaptive Equalization"
year: 2025
venue: JSSC
doi: 10.1109/JSSC.2025.3602683
access: 구독
group: "[[groups/jzhao]]"
tags: [paper, communication]
relation: prior-art
---
# Quasi-static PAM-4 TRX (JSSC 2025)

**T. He et al., JSSC 2025** · **A 9.5-pJ/bit 40-Mbps Quasi-Static Body Channel Transceiver With Compact Adaptive Equalization** · JSSC 2025 · [doi:10.1109/JSSC.2025.3602683](https://doi.org/10.1109/JSSC.2025.3602683) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 180 nm | p.1 |
| 데이터 전송률 | 40 Mb/s | p.1 |
| 에너지/비트 · TX | 31 pJ/b | 계산: 1242 µW ÷ 40 Mb/s (p.8) |
| 에너지/비트 · RX | 9.5 pJ/b | p.1 (RX 380 µW; p.8) |
| 전력 (TX) | 1242 µW | p.8 |
| 반송파/대역 | carrierless (quasi-static) | p.1 |
| 변조 | PAM-4 | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 제목의 9.5 pJ/b는 RX만의 값.

## 관련 페이지
- [[concepts/multilevel-mod]]
- [[concepts/eq]]
- [[concepts/energy-per-bit-scope]]
- [[concepts/carrierless-broadband]]
- [[metrics/energy-per-bit]]
- [[groups/jzhao]] : 소속 연구 그룹
