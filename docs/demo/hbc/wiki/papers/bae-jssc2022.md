---
type: paper
title: "A Miniaturized Wireless Neural Implant With Body-Coupled Power Delivery and Data Transmission"
year: 2022
venue: JSSC
doi: 10.1109/JSSC.2022.3202795
access: 구독
group: "[[groups/bae]]"
tags: [paper, communication]
relation: prior-art
---
# Neural implant BC power+data (JSSC 2022)

**C. Lee et al., JSSC 2022** · **A Miniaturized Wireless Neural Implant With Body-Coupled Power Delivery and Data Transmission** · JSSC 2022 · [doi:10.1109/JSSC.2022.3202795](https://doi.org/10.1109/JSSC.2022.3202795) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 110 nm | p.1 |
| 데이터 전송률 | 20.48 Mb/s | p.1 |
| 에너지/비트 · TRX/시스템 | 32 pJ/b | p.1–2 (임플란트 IC 전체) |
| 전력 (IC 전체) | 644 µW | 계산: 280 µA × 2.3 V (p.1) |
| 반송파/대역 | carrierless (40.96 MHz 펄스) | p.2 |
| 변조 | direct-digital RZ | p.1 |
| 면적 | 4 mm² | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 32 pJ/b는 TX만이 아니라 임플란트 IC 전체 기준.

## 관련 페이지
- [[concepts/cdr]]
- [[concepts/rectifier]]
- [[concepts/energy-per-bit-scope]]
- [[concepts/carrierless-broadband]]
- [[concepts/concurrent-bcp-bcc]]
- [[metrics/energy-per-bit]]
- [[groups/bae]] : 소속 연구 그룹
