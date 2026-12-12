---
type: paper
title: "Self-RAG: Learning to Retrieve, Generate, and Critique through Self-Reflection"
authors: [Akari Asai 외]
year: 2023
venue: arXiv
arxiv: 2310.11511
peer_reviewed: false
source: raw/papers/asai-2023-self-rag.pdf
group: "[[groups/uw]]"
tags: [paper, adaptive, critique]
relation: competitor
read_status: ingested
---
# Self-RAG (Asai 2023)

**Self-RAG: Learning to Retrieve, Generate, and Critique through Self-Reflection** · Akari Asai 외 · arXiv · [arXiv:2310.11511](https://arxiv.org/abs/2310.11511)

**한 줄 요약**: 필요할 때만 검색하고, 검색 문단과 자기 답을 '반성 토큰'으로 스스로 평가하도록 LM 하나를 학습시킨 Self-RAG를 제안했다 (p.1).

## 핵심 기여
- 반성 토큰 네 종류: Retrieve, ISREL, ISSUP, ISUSE (Table 1, p.4).
- 고정 개수 문단을 무조건 넣는 방식은 도움이 안 되는 답을 만들 수 있다고 지적 (p.1).
- `[저자 주장]` 7B·13B 모델이 ChatGPT와 검색 증강 Llama2-chat보다 오픈 QA, 추론, 사실 검증에서 우수 (p.1).

## 관련 페이지
- [[concepts/adaptive-retrieval]] : 필요할 때만 검색
- [[concepts/robust-rag]] : 스스로 비판
- [[papers/yan-2024-crag]] : CRAG가 Self-RAG 위에 적용
- [[groups/uw]] : 소속 연구 그룹
