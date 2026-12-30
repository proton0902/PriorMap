---
type: paper
title: "Wireless Body-Area-Network Transceiver and Low-Power Receiver With High Application Expandability"
year: 2020
venue: JSSC
doi: 10.1109/JSSC.2020.3005765
access: 구독
group: "[[groups/hjyoo]]"
tags: [paper, communication]
relation: prior-art
---
# 802.15.6 + 고속 이중 대역 TRX (JSSC 2020)

**J. Jang et al., JSSC 2020** · **Wireless Body-Area-Network Transceiver and Low-Power Receiver With High Application Expandability** · JSSC 2020 · [doi:10.1109/JSSC.2020.3005765](https://doi.org/10.1109/JSSC.2020.3005765) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 180 nm | p.5 Table I (확인 필요: p.1 본문은 65 nm) |
| 데이터 전송률 | 105 Mb/s | p.5 Table I (21+84 Mb/s. 확인 필요: p.4 본문은 84 Mb/s) |
| 에너지/비트 · TRX/시스템 | 90 pJ/b | p.5 Table I (확인 필요: p.4 본문은 136 pJ/b) |
| 전력 (TX) | 2100 µW | p.5 Table I (RX 9.4 mW) |
| 반송파/대역 | 42/168 MHz 이중 대역 | p.4 |
| 변조 | QPSK (고속 모드) | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 원문 안에서 본문과 표가 다르다. p.4 본문은 ET 모드 84 Mb/s, 136 pJ/b이고 p.1은 65 nm인데, p.5 Table I은 180 nm, 105 Mb/s(21+84), 90 pJ/b, TX 2.1 mW, RX 9.4 mW다. T. He JSSC 2025(p.9)가 표 값을 인용하므로 표 값을 쓰고(2026-12-13 수정), 엇갈리는 공정·전송률·에너지는 확인 필요(?)로 둔다(2026-12-28). 표의 90 pJ/b는 RX 9.4 mW ÷ 105 Mb/s와 같아 수신기만의 값일 수 있다. 별도 저전력 RX는 31 µW, 240 kb/s, 0.13 nJ/b (p.7).

## 관련 페이지
- [[concepts/lna]]
- [[metrics/energy-per-bit]]
- [[groups/hjyoo]] : 소속 연구 그룹
