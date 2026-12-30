---
type: paper
title: "A 16-QAM-based Multi-node BCC System with Bias-electrode-free Multi-channel ExG Readout ICs"
year: 2025
venue: VLSI
doi: 확인 필요
access: 구독
group: "[[groups/je]]"
tags: [paper, communication]
relation: prior-art
---
# 16-QAM 다중 노드 BCC + ExG (VLSI 2025)

**D. Lee et al., VLSI 2025** · **A 16-QAM-based Multi-node BCC System with Bias-electrode-free Multi-channel ExG Readout ICs** · VLSI 2025 · VLSI 2025 (DOI 확인 필요) · 구독 · 원문 PDF는 공개하지 않음(수치와 쪽수만)

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 180 nm | p.3 표 |
| 데이터 전송률 | 8 Mb/s | p.1 |
| 에너지/비트 · TX | 500 pJ/b | p.3 표 |
| 에너지/비트 · RX | 200 pJ/b | p.3 표 |
| 변조 | 16-QAM (2ASK-8PSK) / OOK 전환 | p.1 |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 논문 안에서 값이 엇갈리거나 원문 글만으로 확정할 수 없어 사람이 원문을 봐야 하는 칸이다.

> [!note] 비교할 때 주의
> 채널 손실이 크면 OOK 2 Mb/s로 바꿈 (p.1, p.3 표). 같은 그룹 JSSC 2026(S.-I. Cheon)과 이어지는 다중 노드 ExG 시스템.

## 관련 페이지
- [[concepts/exg-coexistence]]
- [[concepts/multilevel-mod]]
- [[concepts/multi-node-access]]
- [[metrics/energy-per-bit]]
- [[groups/je]] : 소속 연구 그룹
