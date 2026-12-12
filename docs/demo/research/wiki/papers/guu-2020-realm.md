---
type: paper
title: "REALM: Retrieval-Augmented Language Model Pre-Training"
authors: [Kelvin Guu 외]
year: 2020
venue: arXiv
arxiv: 2002.08909
peer_reviewed: false
source: raw/papers/guu-2020-realm.pdf
tags: [paper, pretraining, qa]
relation: foundation
read_status: ingested
---
# REALM (Guu 2020)

**REALM: Retrieval-Augmented Language Model Pre-Training** · Kelvin Guu 외 · arXiv · [arXiv:2002.08909](https://arxiv.org/abs/2002.08909)

**한 줄 요약**: 언어모델 사전학습 단계부터 지식 검색기를 넣고, 마스크 언어모델링 신호로 검색기를 비지도 학습시켰다 (p.1).

## 핵심 기여
- `[저자 주장]` 검색기를 비지도로 사전학습하는 방법을 처음 보였다 (p.1, 2020년 기준).
- 수백만 문서를 고려하는 검색 단계를 거쳐 역전파한다 (p.1).
- 오픈 도메인 QA 세 벤치마크에서 기존 방법보다 절대 정확도 4~16% 높았다 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| 오픈 QA 개선 폭 | +4~16% (절대) | 세 벤치마크, 이전 방법 대비 | p.1 |
| NQ EM | 40.4 | FiD 논문의 비교표 | [[papers/izacard-2020-fid]] Table 1, p.3 |

## 관련 페이지
- [[concepts/retrieval-pretraining]] : 검색 결합 사전학습의 첫 사례
- [[papers/lewis-2020-rag]] : 후속 연구가 비교 대상으로 사용
