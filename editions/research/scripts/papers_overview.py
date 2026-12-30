#!/usr/bin/env python3
"""이 위키의 논문 PDF(raw/papers, 논문 폴더 안에 만든 위키면 그 폴더 전체)를 빠르게 훑는다. $wiki-setup이 분야·지표 초안을 만들 때 쓴다.

사용법 (위키 폴더에서): python3 scripts/papers_overview.py

논문마다 첫 쪽 앞부분, 자주 나온 단위, 비교표(Table)와 FoM이 나오는 쪽을 출력한다.
첫 2쪽과 마지막 5쪽만 읽는다(비교표는 보통 논문 끝에 있다). 전체 읽기는 $wiki-ingest가 한다.
"""
import logging
import re
import shutil
import subprocess
import sys
from collections import Counter
from pathlib import Path

from add_papers import ROOT, paper_files

UNITS = ["pJ/b", "pJ/bit", "nJ/b", "nJ/bit", "fJ/conv", "fJ/c", "Mb/s", "Mbps", "Gb/s", "Gbps", "kb/s", "kbps",
         "GS/s", "MS/s", "kS/s", "SNDR", "SFDR", "ENOB", "FoM", "dBc/Hz", "fs", "ps", "dBm", "dB", "GHz", "MHz", "kHz",
         "mW", "µW", "nW", "mV", "ppm", "mm2", "mm²", "nm", "TOPS/W", "PTE", "BER"]
UNIT_RE = {u: re.compile(r"(?<![A-Za-z])" + re.escape(u) + r"(?![A-Za-z])") for u in UNITS}
COMPARE = re.compile(r"comparison|state[- ]of[- ]the[- ]art|performance summary|benchmark", re.I)
TABLE = re.compile(r"\btable\b", re.I)
FOM = re.compile(r"\bFoM|figure[- ]of[- ]merit", re.I)


def read_pages(path):
    """(전체 쪽수, {쪽 번호: 글자}). 읽을 도구가 없으면 None."""
    try:
        from pypdf import PdfReader
        logging.getLogger("pypdf").setLevel(logging.CRITICAL)  # 글꼴 경고가 화면을 채우지 않게
        reader = PdfReader(str(path))
        n = len(reader.pages)
        want = sorted({1, 2} | set(range(max(1, n - 4), n + 1)))
        return n, {i: reader.pages[i - 1].extract_text() or "" for i in want if i <= n}
    except ImportError:
        exe = shutil.which("pdftotext")
        if not exe:
            return None
        out = subprocess.run([exe, "-layout", str(path), "-"], capture_output=True, check=True)
        pages = out.stdout.decode("utf-8", "replace").split("\f")[:-1]
        n = len(pages)
        return n, {i: t for i, t in enumerate(pages, 1) if i <= 2 or i > n - 5}


def main():
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    pdfs = paper_files()
    if not pdfs:
        print("논문 PDF가 없습니다. raw/papers/에 넣으세요.")
        return 1
    head = 900 if len(pdfs) <= 15 else 450 if len(pdfs) <= 40 else 220
    in_papers = Counter()
    unreadable = []
    print(f"논문 PDF {len(pdfs)}편\n")
    for pdf in pdfs:
        name = pdf.relative_to(ROOT).as_posix()
        try:
            res = read_pages(pdf)
        except Exception as e:  # noqa: BLE001  깨진 PDF 하나 때문에 멈추지 않는다
            unreadable.append(f"{name} ({type(e).__name__})")
            continue
        if res is None:
            print("PDF 읽기 도구가 없습니다. 먼저 실행하세요: python3 -m pip install --user pypdf")
            return 2
        n, pages = res
        text = "\n".join(pages.values()).replace("μ", "µ")
        if len(text.strip()) < 200:
            unreadable.append(f"{name} (글자 없음, 스캔본일 수 있음)")
            continue
        units = Counter({u: len(rx.findall(text)) for u, rx in UNIT_RE.items()})
        top = [(u, c) for u, c in units.most_common(8) if c]
        in_papers.update(u for u, c in units.items() if c)
        tables = [i for i, t in pages.items() if TABLE.search(t) and COMPARE.search(t)]
        foms = [i for i, t in pages.items() if FOM.search(t)]
        print(f"## {name} ({n}쪽)")
        print(re.sub(r"\s+", " ", pages.get(1, "")).strip()[:head])
        print("자주 나온 단위: " + (", ".join(f"{u} {c}" for u, c in top) or "없음"))
        print("비교표가 있을 쪽: " + (", ".join(f"p.{i}" for i in tables) or "못 찾음")
              + " | FoM이 나오는 쪽: " + (", ".join(f"p.{i}" for i in foms) or "없음") + "\n")
    print("## 전체에서 단위·지표가 나온 논문 수")
    print(", ".join(f"{u} {c}편" for u, c in in_papers.most_common(20)) or "없음")
    if unreadable:
        print("\n## 읽지 못한 PDF\n" + "\n".join("- " + u for u in unreadable))
    return 0


if __name__ == "__main__":
    sys.exit(main())
