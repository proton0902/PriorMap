---
type: paper
title: "LightRAG: Simple and Fast Retrieval-Augmented Generation"
authors: [Zirui Guo 외]
year: 2024
venue: arXiv
arxiv: 2410.05779
peer_reviewed: false
source: raw/papers/guo-2024-lightrag.pdf
tags: [paper, graph, efficiency]
relation: competitor
read_status: ingested
---
# LightRAG (Guo 2024)

**LightRAG: Simple and Fast Retrieval-Augmented Generation** · Zirui Guo 외 · arXiv · [arXiv:2410.05779](https://arxiv.org/abs/2410.05779)

**한 줄 요약**: 그래프 구조를 텍스트 색인과 검색에 넣고, 저수준·고수준 두 단계로 검색하는 LightRAG를 제안했다 (p.1).

## 핵심 기여
- 그래프와 벡터 표현을 결합해 관련 엔티티와 관계를 빠르게 찾는다 (p.1).
- 새 데이터를 증분(incremental) 업데이트로 반영 (p.1).
- 엔티티·관계 중심 검색으로 [[papers/edge-2024-graphrag|GraphRAG]]의 커뮤니티 순회보다 검색 비용을 줄였다고 설명 (p.5).

## 관련 페이지
- [[concepts/graph-rag]] : 효율 중심 변형
- [[questions/말뭉치-전체-질문]] : 관련
