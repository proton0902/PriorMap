---
type: metric
tags: [metric, evaluation]
---
# 충실도와 관련성 (RAG 평가 3축)

| 축 | 뜻 | RAGAS 이름 | ARES 이름 |
| --- | --- | --- | --- |
| 충실도 | 답이 주어진 컨텍스트에 근거하는가 | Faithfulness | answer faithfulness |
| 답변 관련성 | 답이 실제 질문에 답하는가 | Answer Relevance | answer relevance |
| 컨텍스트 관련성 | 검색 문맥이 필요한 내용만 담았나 | Context Relevance | context relevance |

출처: [[papers/es-2023-ragas]] (p.3), [[papers/saadfalcon-2023-ares]] (p.1)

> [!note] 정의 차이
> 이름은 같아도 계산법이 다르다. RAGAS는 LLM 프롬프트로, ARES는 미세조정한 판정기와 사람 라벨 소량으로 잰다. 점수를 서로 비교하지 않는다.
