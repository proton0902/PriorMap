---
type: paper
title: "Precise Zero-Shot Dense Retrieval without Relevance Labels"
authors: [Luyu Gao 외]
year: 2022
venue: arXiv
arxiv: 2212.10496
peer_reviewed: false
source: raw/papers/gao-2022-hyde.pdf
group: "[[groups/cmu]]"
tags: [paper, retrieval, zero-shot]
relation: related
read_status: ingested
---
# HyDE (Gao 2022)

**Precise Zero-Shot Dense Retrieval without Relevance Labels** · Luyu Gao 외 · arXiv · [arXiv:2212.10496](https://arxiv.org/abs/2212.10496)

**한 줄 요약**: 질문으로 LLM이 '가상의 답 문서'를 먼저 쓰게 하고, 그 문서의 임베딩으로 실제 문서를 찾는 HyDE를 제안했다 (p.1).

## 핵심 기여
- 가상 문서는 틀린 내용을 담을 수 있지만, 비지도 대조학습 인코더(Contriever)의 임베딩이 실제 말뭉치 근처로 이어 준다 (p.1).
- 관련성 라벨 없이(zero-shot) Contriever보다 크게 좋고, 미세조정된 검색기와 비슷한 성능을 여러 과제·언어에서 보였다 (p.1).

## 관련 페이지
- [[concepts/dense-retrieval]] : 라벨 없는 밀집 검색
- [[concepts/frozen-lm-rag]] : LLM을 고치지 않고 활용
- [[papers/karpukhin-2020-dpr]] : 라벨로 학습하는 밀집 검색과 대비
- [[groups/cmu]] : 소속 연구 그룹
