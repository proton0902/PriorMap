---
type: concept
tags: [concept, retrieval]
---
# 밀집 검색 (Dense Retrieval)

**정의**: 질문과 문서를 같은 벡터 공간에 임베딩하고 가까운 것을 찾는 검색 ([[papers/karpukhin-2020-dpr]], p.1).

## 접근 방식
| 방식 | 대표 논문 | 핵심 | 라벨 |
| --- | --- | --- | --- |
| 이중 인코더 학습 | [[papers/karpukhin-2020-dpr]] | 질문·문단 인코더를 따로 학습 | 필요 |
| 가상 문서 임베딩 | [[papers/gao-2022-hyde]] | LLM이 쓴 가상 답으로 검색 | 불필요 |
| 검색기 비지도 사전학습 | [[papers/guu-2020-realm]] | MLM 신호로 검색기 학습 | 불필요 |

## 수치 (조건 포함)
- NQ Top-20: DPR 78.4 vs BM25 59.1 ([[papers/karpukhin-2020-dpr]], Table 2, p.5)
- 이 검색기를 [[papers/lewis-2020-rag]]가 그대로 사용 (p.2)
