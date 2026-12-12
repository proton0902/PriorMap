---
type: paper
title: "In-Context Retrieval-Augmented Language Models"
authors: [Ori Ram 외]
year: 2023
venue: TACL
arxiv: 2302.00083
peer_reviewed: true
source: raw/papers/ram-2023-incontext-ralm.pdf
tags: [paper, black-box]
relation: related
read_status: ingested
---
# In-Context RALM (Ram 2023)

**In-Context Retrieval-Augmented Language Models** · Ori Ram 외 · TACL · [arXiv:2302.00083](https://arxiv.org/abs/2302.00083)

**한 줄 요약**: 언어모델 구조를 바꾸지 않고 검색 문서를 입력 앞에 붙이기만 해도 언어모델링 성능이 크게 오른다는 것을 보였다 (p.1).

## 핵심 기여
- 기성 범용 검색기(BM25 등)만으로도 모델 크기와 말뭉치에 걸쳐 이득 (p.1).
- 검색·재순위를 RALM에 맞게 특화하면 더 오른다 (p.1).
- API로만 쓰는 모델에도 적용할 수 있다는 점을 강조 (p.1).

## 관련 페이지
- [[concepts/frozen-lm-rag]] : 대표 방법
- [[papers/shi-2023-replug]] : 같은 아이디어
