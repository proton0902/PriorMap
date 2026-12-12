#!/usr/bin/env python3
"""Score a PriorMap fom.csv against a hand-made gold set.

usage: python3 eval/fom-gold/score_fom.py --gold eval/fom-gold/gold.csv --wiki wiki/metrics/fom.csv [--tol 0.02]
"""
import argparse, csv, os, re
from collections import defaultdict

NUM = {"process_nm", "rate_bps", "e_tx", "e_rx", "e_trx", "power_uW", "area_mm2"}
SRC = {"power_uW": "power_src", "modulation": "mod_src", "process_nm": "process_src", "rate_bps": "rate_src", "area_mm2": "area_src"}


def num(v):
    m = re.search(r"-?\d+(?:\.\d+)?(?:[eE][+-]?\d+)?", str(v or "").replace(",", ""))
    return float(m.group(0)) if m else None


def norm(s):
    return re.sub(r"[\s\-_/()]+", "", str(s or "").lower())


def pages(src):
    return {int(p) for p in re.findall(r"p\.\s*(\d+)", src or "")}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--gold", required=True)
    ap.add_argument("--wiki", required=True)
    ap.add_argument("--tol", type=float, default=0.02)
    ap.add_argument("--out", default=None)
    a = ap.parse_args()

    wiki = {r["id"]: r for r in csv.DictReader(open(a.wiki, encoding="utf-8-sig"))}
    gold = [r for r in csv.DictReader(open(a.gold, encoding="utf-8-sig")) if r.get("paper_id")]
    if not gold:
        print("gold.csv가 비어 있습니다. README의 1단계를 먼저 하세요.")
        return

    per = defaultdict(lambda: {"n": 0, "ok": 0, "page_n": 0, "page_ok": 0, "missing": 0, "fabricated": 0})
    rows = []
    for g in gold:
        f, pid = g["field"].strip(), g["paper_id"].strip()
        w = wiki.get(pid, {})
        wv = (w.get(f) or "").strip()
        wsrc = w.get(SRC.get(f, f + "_src"), "") or ""
        gv = (g["value"] or "").strip()
        s = per[f]
        s["n"] += 1
        if gv.upper() == "NA":
            verdict = "fabricated" if wv else "ok"
            if wv:
                s["fabricated"] += 1
            else:
                s["ok"] += 1
        elif not wv:
            verdict = "missing"
            s["missing"] += 1
        elif f in NUM:
            x, y = num(gv), num(wv)
            good = x is not None and y is not None and abs(x - y) <= a.tol * max(abs(x), 1e-12)
            verdict = "ok" if good else "wrong"
            s["ok"] += good
        else:
            good = norm(gv) in norm(wv) or norm(wv) in norm(gv)
            verdict = "ok" if good else "wrong"
            s["ok"] += good
        if g.get("page") and gv.upper() != "NA":
            s["page_n"] += 1
            pok = int(num(g["page"]) or -1) in pages(wsrc)
            s["page_ok"] += pok
        else:
            pok = None
        rows.append((pid, f, gv, wv, wsrc, verdict, pok))

    tot = defaultdict(int)
    lines = ["# PriorMap 정답 세트 채점", "", f"- 정답 칸: {len(gold)}개, 논문 {len({r[0] for r in rows})}편, 숫자 허용 오차 {a.tol:.0%}", "",
             "| 지표 | 칸 | 값 정확 | 쪽 정확 | 빠짐 | 지어냄 |", "| --- | --- | --- | --- | --- | --- |"]
    for f, s in sorted(per.items()):
        for k, v in s.items():
            tot[k] += v
        pr = f"{s['page_ok']}/{s['page_n']}" if s["page_n"] else "–"
        lines.append(f"| {f} | {s['n']} | {s['ok']}/{s['n']} ({s['ok']/s['n']:.0%}) | {pr} | {s['missing']} | {s['fabricated']} |")
    pr = f"{tot['page_ok']}/{tot['page_n']}" if tot["page_n"] else "–"
    lines.append(f"| **전체** | {tot['n']} | **{tot['ok']}/{tot['n']} ({tot['ok']/tot['n']:.0%})** | {pr} | {tot['missing']} | {tot['fabricated']} |")
    lines += ["", "## 틀리거나 빠진 칸", "", "| 논문 | 지표 | 정답 | 위키 | 위키 근거 | 판정 |", "| --- | --- | --- | --- | --- | --- |"]
    for pid, f, gv, wv, wsrc, v, pok in rows:
        if v != "ok" or pok is False:
            lines.append(f"| {pid} | {f} | {gv} | {wv or '–'} | {wsrc or '–'} | {v}{'' if pok is not False else ', 쪽 다름'} |")

    tpath = os.path.join(os.path.dirname(a.gold), "timing.csv")
    if os.path.exists(tpath):
        t = defaultdict(float)
        for r in csv.DictReader(open(tpath, encoding="utf-8-sig")):
            if r.get("who") and num(r.get("minutes")) is not None:
                t[r["who"].strip()] += num(r["minutes"])
        if t:
            lines += ["", "## 걸린 시간 (분)", ""] + [f"- {k}: {v:g}분" for k, v in t.items()]

    text = "\n".join(lines) + "\n"
    print(text)
    out = a.out or os.path.join(os.path.dirname(a.gold), "report.md")
    open(out, "w", encoding="utf-8").write(text)
    print(f"저장: {out}")


if __name__ == "__main__":
    main()
