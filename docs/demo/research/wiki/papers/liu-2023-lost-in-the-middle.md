---
type: paper
title: "Lost in the Middle: How Language Models Use Long Contexts"
authors: [Nelson F. Liu 외]
year: 2023
venue: TACL
arxiv: 2307.03172
peer_reviewed: true
source: raw/papers/liu-2023-lost-in-the-middle.pdf
group: "[[groups/stanford]]"
tags: [paper, long-context, analysis]
relation: related
read_status: ingested
---
# Lost in the Middle (Liu 2023)

**Lost in the Middle: How Language Models Use Long Contexts** · Nelson F. Liu 외 · TACL · [arXiv:2307.03172](https://arxiv.org/abs/2307.03172)

**한 줄 요약**: 정답 문서가 입력의 처음이나 끝에 있을 때 성능이 가장 높고 가운데 있으면 크게 떨어지는 U자 곡선을 보였다 (p.1).

## 핵심 기여
- 다중 문서 QA와 키-값 검색 두 과제로 분석 (p.1).
- 긴 컨텍스트 전용 모델에서도 같은 현상 (p.1).
- 앞쪽 편향(primacy)과 뒤쪽 편향(recency)으로 설명 (p.2).

## 주요 수치
| 지표 | 값 | 조건 | 위치 |
| --- | --- | --- | --- |
| 실험 조건 예 | 문서 20개, 약 4K 토큰, gpt-3.5-turbo | – | Fig.1, p.1 |

## 관련 페이지
- [[concepts/long-context]] : 핵심 근거
- [[questions/검색이-틀렸을-때]] : 문서 순서도 결과를 바꾼다
- [[groups/stanford]] : 소속 연구 그룹
