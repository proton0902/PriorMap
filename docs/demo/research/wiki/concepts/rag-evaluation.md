---
type: concept
tags: [concept, evaluation]
---
# RAG 평가

**정의**: 검색 품질, 근거 충실도, 답의 품질을 따로 재야 한다.

## 프레임워크
| 이름 | 정답 필요 | 평가 방식 | 위치 |
| --- | --- | --- | --- |
| [[papers/es-2023-ragas]] | 불필요 | LLM 프롬프트 기반 3지표 | p.3 |
| [[papers/saadfalcon-2023-ares]] | 소량 (수백 개) | 판정기 미세조정 + PPI | p.1 |
| [[papers/chen-2023-rgb]] | 필요 | 4능력별 테스트셋 | p.1 |

- 지표 정의: [[metrics/faithfulness]], [[metrics/exact-match]]
- 서베이의 평가 정리: [[papers/gao-2023-rag-survey]]
→ [[questions/정답-없는-평가]]
