---
type: paper
title: "A 79 pJ/b 80 Mb/s Full-Duplex Transceiver and a 42.5-µW 100-kb/s Super-Regenerative Transceiver for Body Channel Communication"
year: 2016
venue: JSSC
doi: 10.1109/JSSC.2015.2498761
access: 구독
group: "[[groups/hjyoo]]"
tags: [paper, communication]
relation: prior-art
---
# Dual-band full-duplex (JSSC 2016)

**H. Cho et al., JSSC 2016** · **A 79 pJ/b 80 Mb/s Full-Duplex Transceiver and a 42.5-µW 100-kb/s Super-Regenerative Transceiver for Body Channel Communication** · JSSC 2016 · [doi:10.1109/JSSC.2015.2498761](https://doi.org/10.1109/JSSC.2015.2498761) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 80 Mb/s | p.1 |
| 에너지/비트 · TRX/시스템 | 79 pJ/b | p.6 (확인 필요: 다른 비교표는 RX 값으로 적음) |
| 반송파/대역 | 40 + 160 MHz | p.1 |
| 변조 | BPSK (40 MHz sine + 160 MHz rect.) | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 제목의 79 pJ/b를 ET 모드 전체 에너지로 읽어 TRX 칸에 두었다(p.6). 다른 논문은 이 값을 RX 효율로 인용(BodyWire p.2) → 정의 불일치. Y. Jeon VLSI 2019 비교표도 RX 79 pJ/b(6.3 mW)로 적고, J.-H. Lee VLSI 2017은 TX·RX 합을 100–111 pJ/b로 적는다. 수신기만의 값일 수 있어 확인 필요(?)로 둔다(2026-12-28).

## 관련 페이지
- [[concepts/injection-locking]]
- [[concepts/freq-band-choice]]
- [[concepts/lna]]
- [[concepts/energy-per-bit-scope]]
- [[metrics/energy-per-bit]]
- [[groups/hjyoo]] : 소속 연구 그룹
