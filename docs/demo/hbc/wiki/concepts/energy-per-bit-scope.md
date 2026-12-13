---
type: concept
tags: [concept]
---
# 비트당 에너지의 측정 범위 (TX·RX·TRX)

**한 줄 정의**: 같은 'pJ/b'라도 송신기만(TX), 수신기만(RX), 송수신기 전체(TRX), 시스템 전체(센서 프런트엔드 포함) 중 무엇을 셌는지 논문마다 다르다. 비교표에서 범위를 나누지 않으면 수십 배 차이가 생긴다.

## 이 개념을 쓰는 논문
- [[papers/sen-jssc2019]] : BodyWire (JSSC 2019)
- [[papers/jzhao-jssc2025]] : Quasi-static PAM-4 TRX (JSSC 2025)
- [[papers/hjyoo-jssc2016]] : Dual-band full-duplex (JSSC 2016)
- [[papers/bae-jssc2022]] : Neural implant BC power+data (JSSC 2022)
- [[papers/sen-ojsscs2026]] : Body-Resonance RX (OJ-SSCS 2026)
- [[papers/saligane-cicc2026]] : DMPPM resonant TRX (CICC 2026)

## 비교할 때 알아둘 점
- 제목의 숫자는 가장 좋은 범위를 고른 값인 경우가 많다. 예: [[papers/jzhao-jssc2025]]의 9.5 pJ/b는 RX만, TX는 약 31 pJ/b(계산).
- [[papers/hjyoo-jssc2016]]의 79 pJ/b는 ET 모드 전체 에너지(p.6)인데 다른 논문은 RX 효율로 인용한다.
- [[papers/saligane-cicc2026]]은 제목 2.2, 초록 TX 0.84, 본문 0.85 pJ/b로 한 논문 안에서도 값이 셋이다.
- PriorMap은 TX, RX, TRX/시스템을 다른 열로 저장하고 지도에서 모양을 달리 그린다.
