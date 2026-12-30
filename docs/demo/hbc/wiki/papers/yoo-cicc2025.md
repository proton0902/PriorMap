---
type: paper
title: "A Wireless Biopotential Sensing Node with Simultaneous Body-Channel Communication by TX-Coupled 21 Vpp Common-Mode Interference Suppression"
year: 2025
venue: CICC
doi: 10.1109/CICC63670.2025.10983597
access: 구독
group: "[[groups/yoo]]"
tags: [paper, communication]
relation: prior-art
---
# Biopotential node + BCC (CICC 2025)

**Y. Zhu et al., CICC 2025** · **A Wireless Biopotential Sensing Node with Simultaneous Body-Channel Communication by TX-Coupled 21 Vpp Common-Mode Interference Suppression** · CICC 2025 · [doi:10.1109/CICC63670.2025.10983597](https://doi.org/10.1109/CICC63670.2025.10983597) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 180 nm | p.1 |
| 데이터 전송률 | 500 kb/s | p.2 (비교표) |
| 에너지/비트 · TRX/시스템 | 182 pJ/b | 계산: 91 µW ÷ 500 kb/s (p.1; p.2) |
| 전력 (시스템) | 91 µW | p.1 |
| 반송파/대역 | 1 MHz | p.1 |
| 변조 | OOK | p.2 (그림) |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 182 pJ/b는 ECG 프런트엔드·DC-DC를 포함한 시스템 전력 91 µW를 비교표의 최대 전송률 500 kb/s로 나눈 값입니다. 측정 그림은 100 kb/s 기준이라 (p.2) 이 점은 낙관적입니다. SUSTech Jiamin Li 그룹과 공동(Yoo 공저).

## 관련 페이지
- [[concepts/exg-coexistence]]
- [[metrics/energy-per-bit]]
- [[groups/yoo]] : 소속 연구 그룹
