---
type: answer
question: "이 20편의 pJ/b는 각각 무엇을 센 값인가? 제목의 숫자와 실제 범위가 다른 논문은?"
tags: [answer, example]
---
# Q. 이 20편의 pJ/b는 각각 무엇을 센 값인가? 제목 숫자와 실제 범위가 다른 논문은?

> [!example] 예시 질문
> 이 20편(약 190쪽)을 채팅에 한꺼번에 넣고 물으면 토큰이 많이 들고, TX·RX 범위를 섞거나 없는 숫자를 지어내기 쉬운 조사형 질문입니다. 위키는 논문마다 정리해 둔 표에서 답하고, 숫자마다 쪽 번호를 붙입니다. 실제로는 Codex에서 `$wiki-query`로 묻습니다.

**답**: 범위가 세 가지로 갈린다. 송신기만(TX) 11편, 수신기만(RX) 8편, 송수신기 전체나 시스템 전체(TRX) 8편이다(한 논문이 여러 범위를 보고하기도 함). 제목이나 초록의 대표 숫자가 TX가 아닌 경우가 6편이다.

| 논문 | 대표 숫자 | 실제로 센 범위 | 근거 |
| --- | --- | --- | --- |
| [[papers/jzhao-jssc2025]] | 9.5 pJ/b | RX만. TX는 약 31 pJ/b (계산, p.8) | p.1 |
| [[papers/hjyoo-jssc2016]] | 79 pJ/b | ET 모드 전체 에너지 | p.6 |
| [[papers/sen-ojsscs2026]] | 0.7 pJ/b | 수신 프런트엔드만. 클록 생성 포함 4.5 pJ/b | p.1 |
| [[papers/saligane-cicc2026]] | 2.2 pJ/b | 초록은 TX 0.84, RX 3.2 pJ/b로 따로 보고 | p.1 |
| [[papers/bae-jssc2022]] | 32 pJ/b | 임플란트 IC 전체 | p.1 |
| [[papers/sen-jssc2019]] | 6.3 pJ/b | TRX 전체. RX는 3.27 pJ/b | p.1, p.11 |

**순위가 뒤집히는 예**: 대표 숫자만 보면 [[papers/jzhao-jssc2025]] (9.5)가 [[papers/je-isscc2014]] (TX 31, p.1)보다 3배 좋아 보이지만, TX끼리 비교하면 둘 다 약 31 pJ/b다.

`[해석]` 비교표를 만들 때 pJ/b 열을 TX, RX, TRX로 나누지 않으면 이 6편이 모두 잘못된 줄에 들어간다. 근거: [[concepts/energy-per-bit-scope]].
