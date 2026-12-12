---
type: concept
tags: [concept]
---
# LM을 고치지 않는 RAG

**정의**: 언어모델은 그대로 두고 검색 문서를 입력 앞에 붙이는 방식.

## 대표 논문
- [[papers/shi-2023-replug]]: 블랙박스 LM + LM 신호로 검색기 학습 (p.1)
- [[papers/ram-2023-incontext-ralm]]: 구조 변경·추가 학습 없이 문서만 앞에 붙임 (p.1)
- [[papers/gao-2022-hyde]]: 지시를 따르는 LLM을 그대로 써서 가상 문서 생성 (p.1)

## 왜 중요한가
- `[해석]` API로만 쓰는 모델(ChatGPT 등)에 바로 적용할 수 있다. [[papers/ram-2023-incontext-ralm]]도 이 점을 강조한다 (p.1).
