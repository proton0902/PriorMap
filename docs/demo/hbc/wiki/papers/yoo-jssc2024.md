---
type: paper
title: "Concurrent Body-Coupled Powering and Communication ICs With a Single Electrode"
year: 2024
venue: JSSC
doi: 10.1109/JSSC.2024.3353386
access: CC BY 4.0
group: "[[groups/yoo]]"
tags: [paper, communication]
relation: prior-art
---
# Concurrent BCP+BCC (JSSC 2024)

**J. Li et al., JSSC 2024** · **Concurrent Body-Coupled Powering and Communication ICs With a Single Electrode** · JSSC 2024 · [doi:10.1109/JSSC.2024.3353386](https://doi.org/10.1109/JSSC.2024.3353386) · CC BY 4.0 · 원문 PDF 포함

## 주요 수치 (PriorMap 비교표의 근거)
| 항목 | 값 | 근거 |
| --- | --- | --- |
| 공정 | 40 nm | [p.1](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:1) |
| 데이터 전송률 | 100 kb/s | [p.10](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:10) |
| 에너지/비트 · TX | 180 pJ/b | [계산: 18 µW ÷ 100 kb/s (p.7 Fig.14; p.10)](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:7) |
| 전력 (TX) | 18 µW | [p.7 Fig.14](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:7) |
| 반송파/대역 | uplink 1 MHz | [p.4](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:4) |
| 변조 | OOK uplink | [p.3](https://proton0902.github.io/llm-wiki-kit-ChatGPT-Edu/priormap.html?demo=hbc#ev=yoo-jssc2024:3) |

`계산`은 논문에 적힌 두 값을 나눠 PriorMap이 만든 값이고, `확인 필요`는 사람이 원문 그림·표에서 확인해야 하는 칸이다.

> [!note] 비교할 때 주의
> 센서 노드 업링크. 같은 전극으로 BCP(40 MHz)와 동시 동작. TX 전력은 그림(Fig.14)에만 있음.

## 관련 페이지
- [[concepts/self-interference]]
- [[concepts/concurrent-bcp-bcc]]
- [[concepts/body-coupled-powering]]
- [[concepts/multi-node-access]]
- [[metrics/energy-per-bit]]
- [[groups/yoo]] : 소속 연구 그룹
