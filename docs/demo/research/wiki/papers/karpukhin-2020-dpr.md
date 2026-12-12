---
type: paper
title: "Dense Passage Retrieval for Open-Domain Question Answering"
authors: [Vladimir Karpukhin 외]
year: 2020
venue: EMNLP 2020
arxiv: 2004.04906
peer_reviewed: true
source: raw/papers/karpukhin-2020-dpr.pdf
group: "[[groups/meta-ai]]"
tags: [paper, retrieval, qa]
relation: foundation
read_status: ingested
---
# DPR (Karpukhin 2020)

**Dense Passage Retrieval for Open-Domain Question Answering** · Vladimir Karpukhin 외 · EMNLP 2020 · [arXiv:2004.04906](https://arxiv.org/abs/2004.04906)

**한 줄 요약**: 질문과 문단을 각각 인코딩하는 간단한 이중 인코더(dual encoder)만으로 BM25보다 정확한 문단 검색이 가능함을 보였다 (p.1).

## 핵심 기여
- 적은 수의 질문-문단 쌍으로 임베딩을 학습한다 (p.1).
- Top-20 검색 정확도에서 Lucene-BM25보다 절대 9~19% 높았다 (p.1).
- 이 검색기는 이후 [[papers/lewis-2020-rag|RAG]]의 검색 모듈로 쓰였다 ([[papers/lewis-2020-rag]], p.2).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| Top-20 정확도 (NQ) | 78.4 (DPR) vs 59.1 (BM25) | 단일 데이터셋 학습, 테스트셋 | Table 2, p.5 |

## 관련 페이지
- [[concepts/dense-retrieval]] : 대표 방법
- [[papers/gao-2022-hyde]] : 라벨 없는 밀집 검색으로 확장
- [[groups/meta-ai]] : 소속 연구 그룹
