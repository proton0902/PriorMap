---
type: paper
title: "BodyWire: A 6.3-pJ/b 30-Mb/s −30-dB SIR-Tolerant Broadband Interference-Robust Human Body Communication Transceiver"
year: 2019
venue: JSSC
doi: 10.1109/JSSC.2019.2932852
access: 구독
group: "[[groups/sen]]"
tags: [paper, communication]
relation: prior-art
---
# BodyWire (JSSC 2019)

**S. Maity et al., JSSC 2019** · **BodyWire: A 6.3-pJ/b 30-Mb/s −30-dB SIR-Tolerant Broadband Interference-Robust Human Body Communication Transceiver** · JSSC 2019 · [doi:10.1109/JSSC.2019.2932852](https://doi.org/10.1109/JSSC.2019.2932852) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 30 Mb/s | p.1 |
| 에너지/비트 · TX | 3.1 pJ/b | p.12 (추정: 칩이 아닌 AWG 신호, 1 V 송신 가정 p.11) |
| 에너지/비트 · RX | 3.27 pJ/b | p.11 (p.12 결론은 3.2) |
| 에너지/비트 · TRX/시스템 | 6.3 pJ/b | p.1 (추정 포함: TX 3.1은 추정값 p.12) |
| 반송파/대역 | carrierless (broadband) | p.1 |
| 변조 | NRZ (변조 없음) | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> TX 3.1 pJ/b는 칩 측정값이 아니라 AWG로 만든 신호에 1 V 송신 전압을 가정해 계산한 추정값입니다 (p.11–12). TRX 6.3 = RX 측정 3.2 + TX 추정 3.1 (p.12).

## 관련 페이지
- [[concepts/time-domain-interference]]
- [[concepts/integ-rx]]
- [[concepts/cdr]]
- [[concepts/energy-per-bit-scope]]
- [[concepts/eqs-hbc]]
- [[concepts/carrierless-broadband]]
- [[metrics/energy-per-bit]]
- [[groups/sen]] : 소속 연구 그룹
