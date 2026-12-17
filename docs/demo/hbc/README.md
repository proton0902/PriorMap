# PriorMap 예시: HBC(인체 통신) 관련 논문 52편

PriorMap 사이트(`index.html`)와 Knowledge Graph(`viewer.html?embed=1`)가 불러오는 예시입니다.

- `fom.csv`: 통신 송수신기 논문 24편의 FoM(216칸). 값이 있는 칸마다 원문 쪽 번호(`p.N`, 그림·표 위치)가 붙어 있고, 두 값을 나눠 만든 값은 `계산`(지도에 *), 추정·상한값은 `추정`(†), 원문 안에서 값이 엇갈리는 칸은 `확인 필요`(?)로 표시했습니다. 근거 없는 칸은 비웠습니다.
- `snip.json`, `snip/`: 구독 논문의 숫자가 적힌 줄·그림·표만 잘라 낸 발췌 이미지(183장)와 위치(쪽·단·줄, Fig·Table). 전체 PDF는 싣지 않습니다.
- `circuits.json`: 회로 기법 찾기 탭의 블록별 그림 위치.
- `library.json`: 지도에 넣지 않은 나머지 28편(통신 8, 전력 전달·수확 11, 채널·안전·보안 9)의 서지 정보와 주요 수치. 지도에서 뺀 이유(학회판 중복, 회로 블록, 추정값, 다른 매체)는 각 항목의 요약에 적었습니다.
- `wiki/`: 논문 52편, 개념 28, 연구 그룹 8, 질의응답 4 페이지.
- `pdf/`: 공개 라이선스로 재배포가 허용된 논문만 원문을 담았습니다.
  - `yoo-jssc2024.pdf`: J. Li, Y. Dong, L. Lin, J. S. Y. Tan, J. Y. Fong, J. Yoo, "Concurrent Body-Coupled Powering and Communication ICs With a Single Electrode," IEEE JSSC, 2024. doi:10.1109/JSSC.2024.3353386. CC BY 4.0.
  - `yoo-tbiocas2020.pdf`: J. Li, Y. Dong, J. H. Park, L. Lin, T. Tang, J. Yoo, "Body-Area Powering With Human Body-Coupled Power Transmission and Energy Harvesting ICs," IEEE TBioCAS, 2020. doi:10.1109/TBCAS.2020.3039191. CC BY-NC-ND 4.0 (수정 없이 비상업 재배포).
  - `sen-ojsscs2026.pdf`: Y. Ray, S. Sarkar, S. Sen, "A 50 Mbps Human Body Communication Receiver with 0.7 pJ/b Front-End and Integrating Clock-Data Recovery in 65nm CMOS," IEEE OJ-SSCS, 2026. doi:10.1109/OJSSCS.2026.3727553. CC BY 4.0.
  - `sen-ojsscs2026b.pdf`: L. Ding, A. Ghosh, S. Sen, "e-NFC: A Hardware-Enforced Mutual Authentication Architecture for ULP Wearables Using Capacitive EQS-HBC," IEEE OJ-SSCS, 2026. doi:10.1109/OJSSCS.2026.3687843. CC BY 4.0 (출판 전 저자 수정본).
  - `sen-scirep2019.pdf`: D. Das, S. Maity, B. Chatterjee, S. Sen, "Enabling Covert Body Area Network using Electro-Quasistatic Human Body Communication," Scientific Reports 9:4160, 2019. doi:10.1038/s41598-018-38303-x. CC BY 4.0.
  - `sen-scirep2021.pdf`: M. Nath, S. Maity, S. Avlani, S. Weigand, S. Sen, "Inter-body coupling in electro-quasistatic human body communication: theory and analysis of security and interference properties," Scientific Reports 11:4378, 2021. doi:10.1038/s41598-020-79788-9. CC BY 4.0.
  - `sen-ncomeng2025.pdf`: S. Sarkar, Q. Huang, S. Antal, M. Nath, S. Sen, "Body-resonance: transmission line-like wireless links enabling high-speed wearable communication," Communications Engineering, 2025. doi:10.1038/s44172-025-00533-z. CC BY 4.0.
  - `yoo-ojsscs2025.pdf`: J. S. Y. Tan, Z. Li 외, J. Yoo, "A 0.5 nJ/Conversion Self-Resetting Energy-Autonomous Multi-Node Temperature Sensor With Hybrid Energy Harvesting," IEEE OJ-SSCS, 2025. doi:10.1109/OJSSCS.2025.3642796. CC BY-NC-ND 4.0 (수정 없이 비상업 재배포).
- 각 PDF는 원문 그대로이며 고치지 않았습니다. 그 밖의 논문은 구독 논문이거나 재배포 사본이 없어서 PDF 전체를 싣지 않고 수치, 쪽 번호, DOI와 숫자 부분 발췌만 공개합니다.
- `eval/gold-template.csv`: 정답 세트 검증용 빈 양식(13편 × 7지표). 채우는 방법은 `editions/research/eval/fom-gold/README.md`.

수치는 2026-12-12에 원문 PDF의 텍스트에서 쪽 단위로 추출했고, 2026-12-13에 출판된 비교표 9개와 대조해 인용 불일치 7건을 찾았고, 그 과정에서 논문 자체 오류 2건(한 논문 안에서 값이 엇갈림)을 표에 반영했습니다. 216칸 중 계산 16 · 추정·상한 2 · 확인 필요 4칸은 지도에 * † ? 로 표시되며, 논문에 없는 57칸은 빈칸입니다.
