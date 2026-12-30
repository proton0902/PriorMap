---
type: paper
title: "A 65nm 63.3µW 15Mbps Transceiver with Switched-Capacitor Adiabatic Signaling and Combinatorial-Pulse-Position Modulation for Body-Worn Video-Sensing AR Nodes"
year: 2022
venue: ISSCC
doi: 10.1109/ISSCC42614.2022.9731793
access: 구독
group: "[[groups/sen]]"
tags: [paper, communication]
relation: prior-art
---
# Adiabatic CPPM TRX (ISSCC 2022)

**B. Chatterjee et al., ISSCC 2022** · **A 65nm 63.3µW 15Mbps Transceiver with Switched-Capacitor Adiabatic Signaling and Combinatorial-Pulse-Position Modulation for Body-Worn Video-Sensing AR Nodes** · ISSCC 2022 · [doi:10.1109/ISSCC42614.2022.9731793](https://doi.org/10.1109/ISSCC42614.2022.9731793) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 15 Mb/s | p.1 |
| 에너지/비트 · TX | 4.2 pJ/b | p.1 (클록 포함) |
| 에너지/비트 · RX | 4 pJ/b | p.1 |
| 전력 (TX (+클록)) | 63.3 µW | p.1 (63.3 µW ÷ 15 Mb/s = 4.2 pJ/b, 클록 포함 TX) |
| 반송파/대역 | 20 MHz | p.1 |
| 변조 | CPPM + adiabatic switching | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 제목의 63.3 µW는 송수신 전체가 아니라 클록을 포함한 TX 전력입니다 (4.2 pJ/b × 15 Mb/s, p.1). RX는 4 pJ/b 적분형 수신기 (p.1).

## 관련 페이지
- [[concepts/ppm-family]]
- [[concepts/integ-rx]]
- [[concepts/eqs-hbc]]
- [[concepts/adiabatic-resonant-driving]]
- [[metrics/energy-per-bit]]
- [[groups/sen]] : 소속 연구 그룹
