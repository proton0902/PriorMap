---
type: paper
title: "Corrective Retrieval Augmented Generation"
authors: [Shi-Qi Yan 외]
year: 2024
venue: arXiv
arxiv: 2401.15884
peer_reviewed: false
source: raw/papers/yan-2024-crag.pdf
tags: [paper, robust]
relation: competitor
read_status: ingested
---
# CRAG (Yan 2024)

**Corrective Retrieval Augmented Generation** · Shi-Qi Yan 외 · arXiv · [arXiv:2401.15884](https://arxiv.org/abs/2401.15884)

**한 줄 요약**: 가벼운 검색 평가기로 검색 결과의 품질을 판단하고, 결과가 나쁘면 웹 검색으로 보완하는 CRAG를 제안했다 (p.1).

## 핵심 기여
- 평가 점수에 따라 Correct, Incorrect, Ambiguous 세 행동 중 하나를 고른다 (p.3).
- 문서를 잘게 나눠 걸러 다시 합치는 decompose-then-recompose (p.1).
- [[papers/lewis-2020-rag|RAG]]와 [[papers/asai-2023-self-rag|Self-RAG]]에 붙여 실험 (p.2).

## 관련 페이지
- [[concepts/robust-rag]] : 대표 방법
- [[questions/검색이-틀렸을-때]] : 직접적인 답
