---
type: paper
title: "RAPTOR: Recursive Abstractive Processing for Tree-Organized Retrieval"
authors: [Parth Sarthi 외]
year: 2024
venue: ICLR 2024
arxiv: 2401.18059
peer_reviewed: true
source: raw/papers/sarthi-2024-raptor.pdf
group: "[[groups/stanford]]"
tags: [paper, hierarchy, long-doc]
relation: competitor
read_status: ingested
---
# RAPTOR (Sarthi 2024)

**RAPTOR: Recursive Abstractive Processing for Tree-Organized Retrieval** · Parth Sarthi 외 · ICLR 2024 · [arXiv:2401.18059](https://arxiv.org/abs/2401.18059)

**한 줄 요약**: 문서 조각을 임베딩·군집·요약하기를 반복해 아래에서 위로 요약 트리를 만들고, 그 트리에서 검색하는 RAPTOR를 제안했다 (p.1).

## 핵심 기여
- 짧은 연속 조각만 검색하면 문서 전체 맥락을 놓친다고 지적 (p.1).
- GPT-4와 결합해 QuALITY 최고 성능을 절대 정확도 20% 높였다 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| QuALITY | +20% (절대) | GPT-4와 결합 | p.1 |

## 관련 페이지
- [[concepts/graph-rag]] : 트리 구조 색인
- [[questions/말뭉치-전체-질문]] : 여러 수준의 요약
- [[groups/stanford]] : 소속 연구 그룹
