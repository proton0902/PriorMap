---
type: paper
title: "A 60Mb/s Wideband BCC Transceiver with 150pJ/b RX and 31pJ/b TX for Emerging Wearable Applications"
year: 2014
venue: ISSCC
doi: 10.1109/ISSCC.2014.6757529
access: 구독
group: "[[groups/je]]"
tags: [paper, communication]
relation: prior-art
---
# Wideband Walsh BCC (ISSCC 2014)

**J. Lee et al., ISSCC 2014** · **A 60Mb/s Wideband BCC Transceiver with 150pJ/b RX and 31pJ/b TX for Emerging Wearable Applications** · ISSCC 2014 · [doi:10.1109/ISSCC.2014.6757529](https://doi.org/10.1109/ISSCC.2014.6757529) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 60 Mb/s | p.1 |
| 에너지/비트 · TX | 31 pJ/b | p.1 |
| 에너지/비트 · RX | 150 pJ/b | p.1 |
| 전력 (TX) | 1850 µW | p.1 |
| 반송파/대역 | carrierless (40–80 MHz 대역) | Y. Jeon, VLSI 2019 p.2 Fig.8 비교표 (확인 필요: 원문 본문엔 대역 숫자 없음) |
| 변조 | 3-level Walsh code | p.1 |
| 면적 | 0.072 mm² | p.1 (TX 0.24×0.3) |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> RX는 9.02 mW (p.1).

## 관련 페이지
- [[concepts/walsh-spread-spectrum]]
- [[concepts/eq]]
- [[concepts/carrierless-broadband]]
- [[metrics/energy-per-bit]]
- [[groups/je]] : 소속 연구 그룹
