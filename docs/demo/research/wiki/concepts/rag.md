---
type: concept
tags: [concept, hub]
---
# RAG (검색 증강 생성)

**정의**: 언어모델이 답하기 전에 외부 문서를 검색해 입력에 넣고, 그 문서를 근거로 생성하는 방법 ([[papers/lewis-2020-rag]], p.1).

## 왜 필요한가
- LLM은 환각, 오래된 지식, 근거를 추적할 수 없는 추론 문제가 있다 ([[papers/gao-2023-rag-survey]], p.1).
- 외부 문서를 붙이면 지식을 갱신하기 쉽고 출처를 보여 줄 수 있다 ([[papers/lewis-2020-rag]], p.1).

## 이 위키의 갈래
| 갈래 | 개념 페이지 | 대표 논문 |
| --- | --- | --- |
| 무엇으로 찾나 | [[concepts/dense-retrieval]] | DPR, HyDE |
| 언제부터 붙이나 | [[concepts/retrieval-pretraining]] | REALM, RETRO, Atlas |
| 모델을 고치나 | [[concepts/frozen-lm-rag]] | REPLUG, In-Context RALM |
| 어떻게 읽나 | [[concepts/multi-passage-reading]], [[concepts/long-context]] | FiD, Lost in the Middle |
| 언제 다시 찾나 | [[concepts/adaptive-retrieval]] | IRCoT, FLARE, Self-RAG |
| 틀린 검색 대처 | [[concepts/robust-rag]] | CRAG, RAFT |
| 구조로 묶기 | [[concepts/graph-rag]] | GraphRAG, LightRAG, RAPTOR |
| 어떻게 재나 | [[concepts/rag-evaluation]] | RAGAS, ARES, RGB |

## 전체 지도 (서베이)
- [[concepts/rag-paradigms]]
- [[papers/gao-2023-rag-survey]]
- [[papers/huang-2024-rag-survey]]
- [[papers/fan-2024-rag-llm-survey]]
