---
type: paper
title: "Atlas: Few-shot Learning with Retrieval Augmented Language Models"
authors: [Gautier Izacard 외]
year: 2022
venue: arXiv
arxiv: 2208.03299
peer_reviewed: false
source: raw/papers/izacard-2022-atlas.pdf
group: "[[groups/meta-ai]]"
tags: [paper, pretraining, few-shot]
relation: related
read_status: ingested
---
# Atlas (Izacard 2022)

**Atlas: Few-shot Learning with Retrieval Augmented Language Models** · Gautier Izacard 외 · arXiv · [arXiv:2208.03299](https://arxiv.org/abs/2208.03299)

**한 줄 요약**: 검색 증강 언어모델을 사전학습해 아주 적은 예시로도 지식 집약 과제를 배우게 한 Atlas를 제안했다 (p.1).

## 핵심 기여
- 검색기는 Contriever, 리더는 [[papers/izacard-2020-fid|Fusion-in-Decoder]] 구조를 쓴다 (p.2).
- 문서 색인을 쉽게 바꿔 지식을 갱신할 수 있음을 보였다 (p.1).
- NQ에서 예시 64개만으로 42% 넘는 정확도를 냈고, 50배 큰 540B 모델보다 3% 높았다 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| NQ 정확도 | 42% 이상 | 64-shot | p.1 |

## 관련 페이지
- [[concepts/retrieval-pretraining]] : few-shot 방향의 확장
- [[concepts/multi-passage-reading]] : FiD 구조 사용
- [[groups/meta-ai]] : 소속 연구 그룹
