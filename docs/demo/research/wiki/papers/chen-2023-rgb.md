---
type: paper
title: "Benchmarking Large Language Models in Retrieval-Augmented Generation"
authors: [Jiawei Chen 외]
year: 2023
venue: AAAI 2024
arxiv: 2309.01431
peer_reviewed: true
source: raw/papers/chen-2023-rgb.pdf
tags: [paper, evaluation, benchmark]
relation: related
read_status: ingested
---
# RGB (Chen 2023)

**Benchmarking Large Language Models in Retrieval-Augmented Generation** · Jiawei Chen 외 · AAAI 2024 · [arXiv:2309.01431](https://arxiv.org/abs/2309.01431)

**한 줄 요약**: RAG에 필요한 네 능력(잡음 강건성, 부정 거절, 정보 통합, 반사실 강건성)을 따로 재는 영어·중국어 벤치마크 RGB를 만들었다 (p.1).

## 핵심 기여
- 대표 LLM 6개를 평가 (p.1).
- 잡음에는 어느 정도 강하지만 부정 거절, 정보 통합, 틀린 정보 대처는 여전히 어렵다 (p.1).

## 관련 페이지
- [[concepts/rag-evaluation]] : 능력별 벤치마크
- [[concepts/robust-rag]] : 잘못된 검색 대처의 측정
- [[questions/검색이-틀렸을-때]] : 근거
