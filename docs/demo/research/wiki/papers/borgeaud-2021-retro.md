---
type: paper
title: "Improving language models by retrieving from trillions of tokens"
authors: [Sebastian Borgeaud 외]
year: 2021
venue: arXiv
arxiv: 2112.04426
peer_reviewed: false
source: raw/papers/borgeaud-2021-retro.pdf
tags: [paper, pretraining, lm]
relation: related
read_status: ingested
---
# RETRO (Borgeaud 2021)

**Improving language models by retrieving from trillions of tokens** · Sebastian Borgeaud 외 · arXiv · [arXiv:2112.04426](https://arxiv.org/abs/2112.04426)

**한 줄 요약**: 앞선 토큰과 비슷한 문서 조각을 2조 토큰 데이터베이스에서 찾아 조건으로 넣는 RETRO를 제안했다 (p.1).

## 핵심 기여
- 고정된 BERT 검색기, 학습되는 인코더, chunked cross-attention을 결합한다 (p.1).
- `[저자 주장]` Pile에서 GPT-3, Jurassic-1과 비슷한 성능을 25배 적은 파라미터로 냈다 (p.1).
- 처음부터 학습할 수도, 이미 학습된 트랜스포머에 검색을 붙일 수도 있다 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| 검색 데이터베이스 | 2조 토큰 | – | p.1 |

## 관련 페이지
- [[concepts/retrieval-pretraining]] : 대규모 검색 결합 언어모델
