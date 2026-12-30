---
type: paper
title: "A 100Mb/s Galvanically-Coupled Body-Channel-Communication Transceiver with 4.75pJ/b TX and 26.8pJ/b RX for Bionic Arms"
year: 2019
venue: VLSI
doi: 10.23919/VLSIC.2019.8778040
access: 구독
group: "[[groups/je]]"
tags: [paper, communication]
relation: prior-art
---
# GC-BCC TRX for bionic arms (VLSI 2019)

**Y. Jeon, VLSI 2019** · **A 100Mb/s Galvanically-Coupled Body-Channel-Communication Transceiver with 4.75pJ/b TX and 26.8pJ/b RX for Bionic Arms** · 2019 Symposium on VLSI Circuits · [doi:10.23919/VLSIC.2019.8778040](https://doi.org/10.23919/VLSIC.2019.8778040) · 구독 · 원문 PDF는 공개하지 않음(숫자 부분 발췌만)

**한 줄 요약**: 의수(bionic arm)용으로 이식형 TX와 피부 위 RX를 갈바닉 결합으로 잇고, RX 입력을 100 Ω으로 종단해 채널 대역을 100 MHz 이상으로 넓혀 100 Mb/s를 보낸다 (p.1).

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 0.18 µm (180 nm) | p.1 초록; p.2 Fig.9 |
| 데이터 전송률 | 100 Mb/s | p.1 초록; p.2 Fig.8 |
| 에너지/비트 · TX | 4.75 pJ/b | p.1 초록; p.2 Fig.8 |
| 에너지/비트 · RX | 26.8 pJ/b | p.1 초록; p.2 Fig.8 |
| 에너지/비트 · TRX/시스템 | 31.55 pJ/b | 계산: TX + RX |
| 전력 | TX 0.475 mW, RX 2.68 mW | p.1 왼쪽 단; p.2 Fig.9 |
| 반송파/대역 | carrierless (1–100 MHz) | p.2 Fig.8 |
| 변조 | Bipolar RZ (BRZ) | p.2 Fig.8 |
| 면적 | TX 0.89×0.68 mm², RX 1.45×0.45 mm² (합 1.258 mm²) | p.2 Fig.9 |
| BER | 10⁻⁹ @ 0.5 mA TX 전류 | p.2 Fig.9 |

## 회로 구성
- TX: 50 MHz 수정 발진기로 100 MHz를 만드는 부고조파 주입 잠금 링 발진기(SILRO) + BRZ 인코더 + 전류 구동기. 전하 균형으로 구동기 전력을 0.5 → 0.32 mW로 줄임 (p.1 오른쪽 단, Fig.2·3)
- RX: LNA → VGA → 제곱기(squarer) → 하프레이트 bang-bang CDR, BRZ 오류 검출기 60 µW (p.1, Fig.4·5)

> [!note] 비교할 때 주의
> 갈바닉 결합(galvanic) 차동 신호, 돼지 다리 in-vitro 측정이라 정전 결합 논문들과 채널 조건이 다르다. TX 에너지에 클록(SILRO), RX에 CDR이 포함된다. p.2 Fig.8 비교표는 J.-H. Lee VLSI 2017의 TX·RX를 3.3·13.3 pJ/b로 계산해 넣었다(그 논문엔 TRX 16.6 pJ/b만 적혀 있음).

## 관련 페이지
- [[concepts/cdr]]
- [[concepts/injection-locking]]
- [[concepts/carrierless-broadband]]
- [[concepts/hbc-channel-model]]
- [[metrics/energy-per-bit]]
- [[papers/je-isscc2014]] : 같은 그룹, Fig.8 비교 대상
- [[papers/bkim-vlsi2017]] : Fig.8 비교 대상 ([4])
- [[papers/hjyoo-jssc2019]] : Fig.8 비교 대상 ([5] J. Jang)
- [[groups/je]] : 소속 연구 그룹
