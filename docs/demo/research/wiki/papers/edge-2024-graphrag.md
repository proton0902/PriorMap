---
type: paper
title: "From Local to Global: A GraphRAG Approach to Query-Focused Summarization"
authors: [Darren Edge 외]
year: 2024
venue: arXiv
arxiv: 2404.16130
peer_reviewed: false
source: raw/papers/edge-2024-graphrag.pdf
tags: [paper, graph, summarization]
relation: competitor
read_status: ingested
---
# GraphRAG (Edge 2024)

**From Local to Global: A GraphRAG Approach to Query-Focused Summarization** · Darren Edge 외 · arXiv · [arXiv:2404.16130](https://arxiv.org/abs/2404.16130)

**한 줄 요약**: LLM으로 문서에서 엔티티 지식 그래프를 만들고 커뮤니티별 요약을 미리 써 두어, '이 자료의 주요 주제는?' 같은 전체 질문에 답하는 GraphRAG를 제안했다 (p.1).

## 핵심 기여
- 일반 RAG는 말뭉치 전체를 묻는 질문(global question)에 실패한다고 지적 (p.1).
- 커뮤니티 탐지(예: Leiden)로 그래프를 나눠 병렬로 요약 (p.4).
- 100만 토큰 규모 데이터에서 기존 RAG보다 답의 포괄성과 다양성이 크게 개선 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| 데이터 규모 | 약 100만 토큰 | 전체 질문(global sensemaking) | p.1 |

## 관련 페이지
- [[concepts/graph-rag]] : 대표 방법
- [[questions/말뭉치-전체-질문]] : 직접적인 답
- [[papers/guo-2024-lightrag]] : 더 가벼운 후속
