---
type: paper
title: "Leveraging Passage Retrieval with Generative Models for Open Domain QA"
authors: [Gautier Izacard, Edouard Grave]
year: 2020
venue: arXiv
arxiv: 2007.01282
peer_reviewed: false
source: raw/papers/izacard-2020-fid.pdf
group: "[[groups/meta-ai]]"
tags: [paper, qa, reader]
relation: baseline
read_status: ingested
---
# FiD (Izacard 2020)

**Leveraging Passage Retrieval with Generative Models for Open Domain QA** · Gautier Izacard, Edouard Grave · arXiv · [arXiv:2007.01282](https://arxiv.org/abs/2007.01282)

**한 줄 요약**: 검색한 여러 문단을 각각 인코딩하고 디코더에서 한꺼번에 합치는 생성형 리더(Fusion-in-Decoder)로 NQ·TriviaQA에서 좋은 성능을 냈다 (p.1).

## 핵심 기여
- 검색 문단 수를 늘릴수록 성능이 크게 오른다는 것을 관찰했다 (p.1).
- `[해석]` 여러 문단을 합치는 구조가 이후 [[papers/izacard-2022-atlas|Atlas]]의 기본 구조가 된다 ([[papers/izacard-2022-atlas]], p.2).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| NQ EM | 51.4 (large), 48.2 (base) | 오픈 도메인 테스트 | Table 1, p.3 |
| 같은 표의 RAG | 44.5 | – | Table 1, p.3 |

## 관련 페이지
- [[concepts/multi-passage-reading]] : 대표 방법
- [[concepts/long-context]] : 문단이 많을수록 좋아진다는 관찰
- [[answers/비교표-오픈도메인QA]] : 비교표
- [[groups/meta-ai]] : 소속 연구 그룹
