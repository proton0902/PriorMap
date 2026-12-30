---
type: concept
tags: [concept]
---
# 채널 이득 보상

**한 줄 정의**: 몸 자세·전극 접촉이 바뀌면 채널 이득이 수십 dB 흔들린다. 이를 되돌리는 방법은 그룹마다 다르다: 접촉 임피던스 측정, 수신단 인덕터 공진, 자동 이득 조절(AGC), 기울기 0을 찾는 제어 루프.

## 이 개념을 쓰는 논문
- [[papers/hjyoo-jssc2012]] : Double-FSK WBAN (JSSC 2012) · 접촉 임피던스를 직접 재서 정합 (가장 이른 방식)
- [[papers/sen-jssc2022]] : EQS Res-HBC (JSSC 2022) · 수신단 LC 공진으로 기생 정전용량 상쇄
- [[papers/je-jssc2026]] : Four-node limb ExG BCC (JSSC 2026) · 인덕터 없이 자동 이득 조절(AGC)
- [[papers/jzhao-tbiocas2019]] : An Auto Loss Compensation System for Capacitive-Coupled Body Channel Communication (IEEE TBioCAS 2019) · 수신단 인덕터 + 기울기 0 추적 제어 (PCB 시제품)

## 비교할 때 알아둘 점
- [[papers/jzhao-tbiocas2019]]는 칩이 아니라 PCB 시제품이라 숫자를 칩과 바로 비교하면 안 된다.

## 관련 개념
- [[concepts/hbc-channel-model]]
- [[concepts/resonant-tx]]
- [[concepts/lna]]
