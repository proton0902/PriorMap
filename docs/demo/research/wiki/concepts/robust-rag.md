---
type: concept
tags: [concept]
---
# 잘못된 검색에 강한 RAG

**정의**: 검색 결과가 틀리거나 관련 없을 때도 답을 망치지 않게 하는 방법.

## 접근
| 접근 | 대표 논문 | 방법 |
| --- | --- | --- |
| 추론 때 교정 | [[papers/yan-2024-crag]] | 평가기 → Correct/Incorrect/Ambiguous → 웹 검색 보완 (p.3) |
| 스스로 비판 | [[papers/asai-2023-self-rag]] | ISREL·ISSUP 토큰 (p.4) |
| 학습으로 대비 | [[papers/zhang-2024-raft]] | 방해 문서를 섞어 미세조정 (p.1) |
| 측정 | [[papers/chen-2023-rgb]] | 부정 거절, 반사실 강건성 (p.1) |

→ [[questions/검색이-틀렸을-때]]
