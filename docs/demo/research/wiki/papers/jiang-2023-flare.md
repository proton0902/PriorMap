---
type: paper
title: "Active Retrieval Augmented Generation"
authors: [Zhengbao Jiang 외]
year: 2023
venue: EMNLP 2023
arxiv: 2305.06983
peer_reviewed: true
source: raw/papers/jiang-2023-flare.pdf
group: "[[groups/cmu]]"
tags: [paper, adaptive, long-form]
relation: related
read_status: ingested
---
# FLARE (Jiang 2023)

**Active Retrieval Augmented Generation** · Zhengbao Jiang 외 · EMNLP 2023 · [arXiv:2305.06983](https://arxiv.org/abs/2305.06983)

**한 줄 요약**: 다음 문장을 미리 써 보고, 확신이 낮은 토큰이 있으면 그 문장을 질의로 다시 검색해 고쳐 쓰는 FLARE를 제안했다 (p.1).

## 핵심 기여
- 입력으로 한 번만 검색하는 방식은 긴 글 생성에 한계가 있다고 지적 (p.1).
- '언제, 무엇을 검색할지' 정하는 능동 검색(active retrieval)으로 일반화했다 (p.1).
- 긴 글 지식 집약 생성 4개 과제에서 우수하거나 비슷한 성능 (p.1).

## 관련 페이지
- [[concepts/adaptive-retrieval]] : 대표 방법
- [[papers/trivedi-2022-ircot]] : 반복 검색
- [[groups/cmu]] : 소속 연구 그룹
