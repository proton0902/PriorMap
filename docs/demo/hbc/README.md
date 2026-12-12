# PriorMap 예시: HBC(인체 통신) 회로 논문 23편

`priormap.html?demo=hbc`와 `viewer.html?demo=hbc`가 불러오는 예시입니다.

- `fom.csv`: 통신 송수신기 논문 20편의 FoM. 모든 칸에 원문 쪽 번호(`p.N`, 그림·표 위치)가 붙어 있고, 두 값을 나눠 만든 값은 `계산`, 원문 그림에서 사람이 확인해야 하는 칸은 `확인 필요`로 표시했습니다.
- `wiki/`: 논문 23편(통신 20 + 바디 커플링 전력 전달 3), 개념 8, 연구 그룹 8, 질의응답 4 페이지.
- `pdf/`: 공개 라이선스로 재배포가 허용된 논문만 원문을 담았습니다.
  - `yoo-jssc2024.pdf`: J. Li, Y. Dong, L. Lin, J. S. Y. Tan, J. Y. Fong, J. Yoo, "Concurrent Body-Coupled Powering and Communication ICs With a Single Electrode," IEEE JSSC, 2024. doi:10.1109/JSSC.2024.3353386. CC BY 4.0.
  - `yoo-ojsscs2025.pdf`: J. S. Y. Tan, Z. Li 외, J. Yoo, "A 0.5 nJ/Conversion Self-Resetting Energy-Autonomous Multi-Node Temperature Sensor With Hybrid Energy Harvesting," IEEE OJ-SSCS, 2025. doi:10.1109/OJSSCS.2025.3642796. CC BY-NC-ND 4.0 (수정 없이 비상업 재배포).
- 그 밖의 논문은 구독 논문이므로 PDF를 싣지 않고 수치, 쪽 번호, DOI만 공개합니다.
- `eval/gold-template.csv`: 정답 세트 검증용 빈 양식(13편 × 7지표). 채우는 방법은 `editions/research/eval/fom-gold/README.md`.

수치는 2026-12-12에 원문 PDF의 텍스트에서 쪽 단위로 추출했습니다. 1회 추출이며, 사람 정답 세트로 검증하기 전입니다.
