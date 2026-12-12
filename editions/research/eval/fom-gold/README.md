# PriorMap 정답 세트 검증

"위키가 뽑은 비교표 숫자가 맞는가, 사람보다 얼마나 빠른가"를 재는 키트입니다.

## 1. 정답 만들기 (사람, 직접)
1. 논문 10~15편을 고릅니다. 쉬운 것만 고르지 말고 수치가 그림에만 있는 논문을 2~3편 섞습니다.
2. **위키나 AI를 보지 않고** 원문 PDF만 보고 `gold.csv`를 채웁니다. 한 줄 = 논문 하나의 지표 하나.
   - `field`: `process_nm`, `rate_bps`, `e_tx`, `e_rx`, `e_trx`, `power_uW`, `modulation`, `area_mm2` 중 하나
   - `value`: 숫자는 단위 없이 (`rate_bps`는 b/s, `power_uW`는 µW, 에너지는 pJ/b)
   - `page`: 그 값을 찾은 쪽
   - 논문에 없으면 `value`에 `NA`
3. 논문마다 시작과 끝 시각을 `timing.csv`에 적습니다(분 단위면 충분). 위키 쪽 시간은 `$wiki-ingest` + `$wiki-map` 실행 시간을 같은 방식으로 적습니다.

## 2. 채점
```
python3 eval/fom-gold/score_fom.py --gold eval/fom-gold/gold.csv --wiki wiki/metrics/fom.csv
```
- 숫자: 상대 오차 2% 이내면 정답 (`--tol 0.05`로 바꿀 수 있음)
- 글자(변조 등): 소문자·공백을 무시하고 한쪽이 다른 쪽을 포함하면 정답
- 쪽 번호: 위키 근거에 정답 쪽이 들어 있으면 정답
- 정답이 `NA`인데 위키가 값을 넣었으면 **지어냄**으로 셉니다
- 결과는 화면과 `eval/fom-gold/report.md`에 저장됩니다

## 3. 보고서에 쓸 것
지표별 정확도, 쪽 번호 정확도, 지어낸 칸 수, 사람 대비 시간. 1회 실행 결과임을 함께 적습니다.
