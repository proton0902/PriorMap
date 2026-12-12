---
type: metric
tags: [metric, fom]
---
# 에너지/비트 (pJ/b)

**정의**: 전력 ÷ 데이터 전송률. 1 µW로 1 Mb/s를 보내면 1 pJ/b.

## 비교할 때 지킬 것
- 범위를 반드시 적는다: TX, RX, TRX, 시스템. 자세한 이유는 [[concepts/energy-per-bit-scope]].
- 같은 칩도 전송률에 따라 pJ/b가 바뀐다. 최대 전송률 기준인지 적는다.
- 논문에 pJ/b가 없고 전력과 전송률만 있으면 나눠서 쓰되 `계산`으로 표시한다.

## PriorMap 지도에서
- 가로축 전송률, 세로축 pJ/b, 둘 다 로그.
- 대각선은 같은 전력선이다 (전력 = pJ/b × 전송률). 1 µW부터 10 mW까지.
- 왼쪽 아래(높은 전송률, 낮은 pJ/b)로 갈수록 좋다. 가장 바깥 점들을 이은 선이 지금까지의 한계(Pareto 경계).

[PriorMap에서 보기](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc)
