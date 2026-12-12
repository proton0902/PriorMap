---
type: paper
title: "ARES: An Automated Evaluation Framework for Retrieval-Augmented Generation Systems"
authors: [Jon Saad-Falcon 외]
year: 2023
venue: NAACL 2024
arxiv: 2311.09476
peer_reviewed: true
source: raw/papers/saadfalcon-2023-ares.pdf
group: "[[groups/stanford]]"
tags: [paper, evaluation]
relation: related
read_status: ingested
---
# ARES (Saad-Falcon 2023)

**ARES: An Automated Evaluation Framework for Retrieval-Augmented Generation Systems** · Jon Saad-Falcon 외 · NAACL 2024 · [arXiv:2311.09476](https://arxiv.org/abs/2311.09476)

**한 줄 요약**: 합성 데이터로 가벼운 LM 판정기를 미세조정하고, 사람 라벨 소량으로 예측 기반 추론(PPI)을 해 RAG를 평가하는 ARES를 제안했다 (p.1).

## 핵심 기여
- 평가 축: 컨텍스트 관련성, 답변 충실도, 답변 관련성 (p.1).
- KILT, SuperGLUE, AIS의 8개 과제에서 사람 주석 수백 개만으로 정확히 평가 (p.1).
- [[papers/es-2023-ragas|RAGAS]]를 비교 대상으로 언급 (p.1).

## 관련 페이지
- [[metrics/faithfulness]] : 같은 3축
- [[concepts/rag-evaluation]] : 판정기 학습 방식
- [[groups/stanford]] : 소속 연구 그룹
