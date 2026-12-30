---
type: paper
title: "A 1.1-mW Ground Effect-Resilient Body-Coupled Communication Transceiver With Pseudo OFDM for Head and Body Area Network"
year: 2017
venue: JSSC
doi: 10.1109/JSSC.2017.2713522
access: 구독
group: "[[groups/yoo]]"
tags: [paper, communication]
relation: prior-art
---
# P-OFDM ground-effect (JSSC 2017)

**W. Saadeh et al., JSSC Oct. 2017** · **A 1.1-mW Ground Effect-Resilient Body-Coupled Communication Transceiver With Pseudo OFDM for Head and Body Area Network** · JSSC 2017 · [doi:10.1109/JSSC.2017.2713522](https://doi.org/10.1109/JSSC.2017.2713522) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 65 nm | p.1 |
| 데이터 전송률 | 2 Mb/s | p.1 |
| 에너지/비트 · TX | 435 pJ/b | 계산: TX 0.87 mW ÷ 2 Mb/s (p.10 Fig.25) |
| 에너지/비트 · RX | 550 pJ/b | 계산: RX 1.1 mW ÷ 2 Mb/s (p.10 Fig.25) |
| 전력 (RX) | 1100 µW | p.10 Fig.25 (TX는 870 µW) |
| 변조 | P-OFDM (BPSK-OFDM + FSK) | p.1 |
| 면적 | 0.54 mm² | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 제목의 1.1 mW는 송수신 전체가 아니라 RX 전력이다 (p.10 Fig.25: TX 0.87 mW, RX 1.1 mW). 처음에는 송수신 전체로 읽었다가 비교표 대조에서 고쳤다(2026-12-13). 전송률 200 kb/s–2 Mb/s 가변, pJ/b는 최대 전송률 기준 계산값.

## 관련 페이지
- [[concepts/freq-band-choice]]
- [[concepts/lna]]
- [[concepts/p-ofdm]]
- [[metrics/energy-per-bit]]
- [[groups/yoo]] : 소속 연구 그룹
