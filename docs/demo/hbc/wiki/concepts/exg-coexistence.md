---
type: concept
tags: [concept]
---
# 생체신호 측정과 통신의 공존

**한 줄 정의**: 심전도·근전도(ExG)를 재는 전극으로 데이터도 보내면 서로 간섭한다. 두 일을 정말 동시에 하는 방법(공통 모드 간섭 억제)과, 시간을 나눠 번갈아 하는 방법이 있다.

## 이 개념을 쓰는 논문
- [[papers/yoo-cicc2025]] : Biopotential node + BCC (CICC 2025) · 송신 신호를 결합한 21 Vpp 공통 모드 간섭 억제, 동시 동작
- [[papers/je-vlsi2025]] : 16-QAM 다중 노드 BCC + ExG (VLSI 2025) · 시간 분할 + 16-QAM으로 전송률 보충, 바이어스 전극 없음
- [[papers/je-jssc2026]] : Four-node limb ExG BCC (JSSC 2026) · 4노드 시간 분할 + 자동 이득 조절

## 관련 개념
- [[concepts/multi-node-access]]
- [[concepts/multilevel-mod]]
