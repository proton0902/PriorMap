---
type: answer
tags: [answer, compare]
---
# 비교표: 오픈 도메인 QA (NQ, Exact Match)

같은 표 하나([[papers/izacard-2020-fid]] Table 1, p.3)에서 옮겨 조건을 맞췄습니다.

| 모델 | NQ EM | 비고 |
| --- | --- | --- |
| [[papers/guu-2020-realm]] | 40.4 | 검색 결합 사전학습 |
| [[papers/karpukhin-2020-dpr]] | 41.5 | 밀집 검색 + 추출형 리더 |
| [[papers/lewis-2020-rag]] | 44.5 | RAG-Sequence |
| [[papers/izacard-2020-fid]] | 51.4 | FiD large |

- RAG 원 논문의 표도 같은 값(44.5, DPR 41.5, REALM 40.4)을 보고한다 ([[papers/lewis-2020-rag]], Table 1, p.6).

> [!warning] 이 표에 넣지 않은 것
> [[papers/izacard-2022-atlas]]의 "NQ 42% 이상"은 예시 64개만 쓴 few-shot 조건이라 (p.1) 위 표(전체 학습 데이터)와 비교하지 않는다.
