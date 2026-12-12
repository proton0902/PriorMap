---
type: paper
title: "RAFT: Adapting Language Model to Domain Specific RAG"
authors: [Tianjun Zhang 외]
year: 2024
venue: arXiv
arxiv: 2403.10131
peer_reviewed: false
source: raw/papers/zhang-2024-raft.pdf
tags: [paper, fine-tuning, domain]
relation: related
read_status: ingested
---
# RAFT (Zhang 2024)

**RAFT: Adapting Language Model to Domain Specific RAG** · Tianjun Zhang 외 · arXiv · [arXiv:2403.10131](https://arxiv.org/abs/2403.10131)

**한 줄 요약**: 질문과 검색 문서를 함께 주고, 도움이 안 되는 '방해 문서'는 무시하고 근거 문장을 그대로 인용하도록 미세조정하는 RAFT를 제안했다 (p.1).

## 핵심 기여
- CoT 형식 답변과 결합 (p.1).
- PubMed, HotpotQA, Gorilla에서 도메인 RAG 성능이 꾸준히 올랐다 (p.1).

## 관련 페이지
- [[concepts/robust-rag]] : 방해 문서에 강해지도록 학습
- [[questions/검색이-틀렸을-때]] : 학습으로 대처
