---
type: paper
title: "Interleaving Retrieval with Chain-of-Thought Reasoning for Knowledge-Intensive Multi-Step Questions"
authors: [Harsh Trivedi 외]
year: 2022
venue: ACL 2023
arxiv: 2212.10509
peer_reviewed: true
source: raw/papers/trivedi-2022-ircot.pdf
tags: [paper, multi-hop, adaptive]
relation: related
read_status: ingested
---
# IRCoT (Trivedi 2022)

**Interleaving Retrieval with Chain-of-Thought Reasoning for Knowledge-Intensive Multi-Step Questions** · Harsh Trivedi 외 · ACL 2023 · [arXiv:2212.10509](https://arxiv.org/abs/2212.10509)

**한 줄 요약**: 추론 문장(CoT)을 한 줄 쓸 때마다 그 문장으로 다시 검색하는 IRCoT로 다단계 질문에 답했다 (p.1).

## 핵심 기여
- 한 번 검색하고 읽는 방식은 다단계 QA에 부족하다고 관찰했다 (p.1).
- GPT3와 함께 쓸 때 검색은 최대 21점, QA는 최대 15점 올랐다 (HotpotQA, 2WikiMultihopQA, MuSiQue, IIRC) (p.1).
- Flan-T5-large 같은 작은 모델에서도 추가 학습 없이 비슷한 이득 (p.1).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| 검색 개선 | 최대 +21점 | 4개 데이터셋, GPT3 | p.1 |
| QA 개선 | 최대 +15점 | 같은 조건 | p.1 |

## 관련 페이지
- [[concepts/adaptive-retrieval]] : 생성 도중 반복 검색
- [[papers/jiang-2023-flare]] : 같은 문제의식
