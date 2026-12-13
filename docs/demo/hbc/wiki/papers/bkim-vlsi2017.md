---
type: paper
title: "A 16.6-pJ/b 150-Mb/s Body Channel Communication Transceiver with Decision Feedback Equalization Improving >200% Area Efficiency"
year: 2017
venue: VLSI
doi: 10.23919/VLSIC.2017.8008549
access: 구독
group: "[[groups/bkim]]"
tags: [paper, communication]
relation: prior-art
---
# DFE BCC TRX 150 Mb/s (VLSI 2017)

**J.-H. Lee, VLSI 2017** · **A 16.6-pJ/b 150-Mb/s Body Channel Communication Transceiver with Decision Feedback Equalization Improving >200% Area Efficiency** · 2017 Symposium on VLSI Circuits · [doi:10.23919/VLSIC.2017.8008549](https://doi.org/10.23919/VLSIC.2017.8008549) · 구독 · 원문 PDF는 공개하지 않음(숫자 부분 발췌만)

**한 줄 요약**: 몸 채널의 좁은 대역을 넓히려고 인체 통신에 처음으로 결정 궤환 등화기(DFE, 8탭)를 넣어, 팔 20 cm에서 150 Mb/s를 16.6 pJ/b로 보낸다 (p.1 초록).

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 초록 |
| 데이터 전송률 | 150 Mb/s (20 cm), 100 Mb/s (1.0 m) | p.1 초록 |
| 에너지/비트 · TX | 3.27 pJ/b | 계산: TX 0.49 mW ÷ 150 Mb/s (p.1 오른쪽 단) |
| 에너지/비트 · RX | 13.3 pJ/b | 계산: RX 2.0 mW ÷ 150 Mb/s (p.1 오른쪽 단) |
| 에너지/비트 · TRX/시스템 | 16.6 pJ/b | p.1 초록; p.2 Table I |
| 전력 (TRX) | 2.49 mW | 계산: TX 0.49 + RX 2.0 mW |
| 반송파/대역 | carrierless (DC–75 MHz, Nyquist) | p.1 왼쪽 단 |
| 변조 | NRZ + 8-tap DFE | p.2 Table I |
| 면적 | 0.00558 mm² (TX 0.00348 + RX 0.0021) | p.2 Table I |
| BER | < 10⁻⁶ | p.1 초록 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이다.

## 회로 구성
- TX: 40개 tri-state SST 인버터 뱅크로 구동 세기를 조절하는 단일 종단 전압 모드 드라이버 (p.1, Fig.3(a))
- RX: 1 kΩ 종단 + 전류 합산형 8탭 풀레이트 DFE, 센스 앰프 슬라이서 (p.1, Fig.3(b))

> [!note] 비교할 때 주의
> 정전 결합(capacitive) 단일 종단 신호. 팔 20 cm, 움직임 없음. 1.0 m(팔–팔)에서는 100 Mb/s · 23.5 pJ/b. 클록 복원(CDR) 회로는 없다 (Jeon VLSI 2019 p.2도 이 점을 지적).
> 이 논문의 Table I은 H. Cho JSSC'15 TX 전력을 1.7–2.6 mW로 적는다.

## 관련 페이지
- [[concepts/eq]]
- [[concepts/carrierless-broadband]]
- [[metrics/energy-per-bit]]
- [[papers/bkim-esscirc2022]] : 같은 그룹의 후속 (적응형 DFE + CDR, 28 nm)
- [[papers/je-isscc2014]] : Table I 비교 대상 (3-level Walsh)
- [[papers/je-vlsi2019]] : 이 논문을 비교표에 인용
- [[groups/bkim]] : 소속 연구 그룹
