---
type: paper
title: "REPLUG: Retrieval-Augmented Black-Box Language Models"
authors: [Weijia Shi 외]
year: 2023
venue: arXiv
arxiv: 2301.12652
peer_reviewed: false
source: raw/papers/shi-2023-replug.pdf
group: "[[groups/uw]]"
tags: [paper, black-box]
relation: related
read_status: ingested
---
# REPLUG (Shi 2023)

**REPLUG: Retrieval-Augmented Black-Box Language Models** · Weijia Shi 외 · arXiv · [arXiv:2301.12652](https://arxiv.org/abs/2301.12652)

**한 줄 요약**: 언어모델을 블랙박스로 두고 검색한 문서를 입력 앞에 붙이기만 하는 REPLUG를 제안했다 (p.1).

## 핵심 기여
- 언어모델의 예측 결과로 검색기를 학습시킬 수 있다 (p.1).
- 튜닝한 검색기로 GPT-3(175B) 언어모델링 6.3%, Codex 5-shot MMLU 5.1% 향상 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| GPT-3 언어모델링 | +6.3% | 튜닝한 검색기 | p.1 |
| Codex 5-shot MMLU | +5.1% | – | p.1 |

## 관련 페이지
- [[concepts/frozen-lm-rag]] : 대표 방법
- [[papers/ram-2023-incontext-ralm]] : 같은 시기, 같은 아이디어
- [[groups/uw]] : 소속 연구 그룹
