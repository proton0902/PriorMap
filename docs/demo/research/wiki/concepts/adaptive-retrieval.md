---
type: concept
tags: [concept]
---
# 능동·반복 검색

**정의**: 한 번만 검색하지 않고, 생성 도중 '언제·무엇을' 검색할지 정하는 방식.

## 방식 비교
| 방식 | 대표 논문 | 검색 계기 |
| --- | --- | --- |
| CoT 문장마다 | [[papers/trivedi-2022-ircot]] | 추론 한 줄 생성 후 (p.1) |
| 확신 낮을 때 | [[papers/jiang-2023-flare]] | 다음 문장에 확신 낮은 토큰 (p.1) |
| 모델이 판단 | [[papers/asai-2023-self-rag]] | Retrieve 반성 토큰 (Table 1, p.4) |
