---
type: metric
tags: [metric, qa]
---
# Exact Match (EM)

**정의**: 생성한 답이 정답 문자열과 (정규화 후) 정확히 같으면 1, 아니면 0. 평균을 % 로 쓴다.

## 이 위키에서 쓰는 곳
- 오픈 도메인 QA 점수 ([[papers/lewis-2020-rag]], p.4: "report Exact Match (EM) scores")
- [[answers/비교표-오픈도메인QA]]

> [!note] 비교 주의
> 같은 EM이어도 테스트셋 버전(예: TriviaQA 오픈 테스트 vs 위키 테스트)이 다르면 비교하지 않는다 ([[papers/lewis-2020-rag]], Table 1 설명, p.6).
