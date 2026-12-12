---
type: paper
title: "Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks"
authors: [Patrick Lewis 외]
year: 2020
venue: NeurIPS 2020
arxiv: 2005.11401
peer_reviewed: true
source: raw/papers/lewis-2020-rag.pdf
group: "[[groups/meta-ai]]"
tags: [paper, rag, qa]
relation: foundation
read_status: ingested
---
# RAG (Lewis 2020)

**Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks** · Patrick Lewis 외 · NeurIPS 2020 · [arXiv:2005.11401](https://arxiv.org/abs/2005.11401)

**한 줄 요약**: 사전학습된 seq2seq 모델(파라메트릭 기억)에 위키백과 밀집 벡터 색인(비파라메트릭 기억)을 붙여, 검색한 문단을 보고 답을 생성하는 RAG를 제안했다 (p.1).

## 핵심 기여
- 검색기는 [[papers/karpukhin-2020-dpr|DPR]], 생성기는 BART를 쓰고 둘을 끝까지(end-to-end) 함께 학습한다 (p.2).
- 답 전체에 같은 문단을 쓰는 RAG-Sequence와 토큰마다 다른 문단을 쓸 수 있는 RAG-Token 두 방식을 비교했다 (p.1).
- `[저자 주장]` 오픈 도메인 QA 3개에서 최고 성능, 생성 과제에서 파라메트릭 전용 모델보다 더 구체적이고 사실적인 문장 (p.1, 2020년 기준).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| NQ Exact Match | 44.5 (RAG-Seq.), 44.1 (RAG-Token) | 오픈 도메인 NQ 테스트 | Table 1, p.6 |
| 비교: DPR / REALM | 41.5 / 40.4 | 같은 표 | Table 1, p.6 |

## 관련 페이지
- [[concepts/rag]] : 이 위키의 출발점이 된 논문
- [[concepts/multi-passage-reading]] : 여러 문단을 보고 생성
- [[papers/guu-2020-realm]] : 같은 표에서 비교한 선행 연구
- [[metrics/exact-match]] : QA 성능 지표
- [[groups/meta-ai]] : 소속 연구 그룹
