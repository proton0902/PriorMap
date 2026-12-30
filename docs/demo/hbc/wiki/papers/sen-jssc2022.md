---
type: paper
title: "EQS Res-HBC: A 65-nm Electro-Quasistatic Resonant 5–240 µW Human Whole-Body Powering and 2.19 µW Communication SoC With Automatic Maximum Resonant Power Tracking"
year: 2022
venue: JSSC
doi: 10.1109/JSSC.2022.3142177
access: 구독
group: "[[groups/sen]]"
tags: [paper, communication]
relation: prior-art
---
# EQS Res-HBC (JSSC 2022)

**N. Modak et al., JSSC 2022** · **EQS Res-HBC: A 65-nm Electro-Quasistatic Resonant 5–240 µW Human Whole-Body Powering and 2.19 µW Communication SoC With Automatic Maximum Resonant Power Tracking** · JSSC 2022 · [doi:10.1109/JSSC.2022.3142177](https://doi.org/10.1109/JSSC.2022.3142177) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 20 kb/s | p.10 |
| 에너지/비트 · TX | 110 pJ/b | 계산: 2.19 µW ÷ 20 kb/s (p.10) |
| 에너지/비트 · RX | 3.6 pJ/b | 계산: 72 nW ÷ 20 kb/s (p.10) |
| 전력 (TX) | 2.19 µW | p.10 |
| 반송파/대역 | EQS 공진 (~1 MHz) | p.10 |
| 변조 | OOK | p.7 |
| 면적 | 0.13 mm² | p.9 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 전력 전달(BCP)과 통신 동시.

## 관련 페이지
- [[concepts/channel-gain-compensation]]
- [[concepts/rectifier]]
- [[concepts/resonant-tx]]
- [[concepts/eqs-hbc]]
- [[concepts/concurrent-bcp-bcc]]
- [[concepts/body-coupled-powering]]
- [[metrics/energy-per-bit]]
- [[groups/sen]] : 소속 연구 그룹
