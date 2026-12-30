#!/usr/bin/env python3
"""내 논문 폴더의 PDF를 raw/papers/로 복사한다. 원본 폴더는 읽기만 하고 바꾸지 않는다.

사용법 (위키 폴더에서):
    python3 scripts/add_papers.py "D:/내 논문"   # 이 폴더를 연결하고 PDF 복사 (하위 폴더 포함)
    python3 scripts/add_papers.py                # 연결해 둔 폴더에서 새 PDF만 가져오기

연결한 경로는 raw/.papers-source에 적어 둔다. 이미 가져온 PDF는 건너뛴다.
raw/.papers-source가 "."이면 이 위키가 논문 폴더 안에 바로 만들어진 것이므로 복사하지 않고 편수만 센다.
이름이 같고 내용이 다른 PDF는 이름 뒤에 -2, -3을 붙인다. 표준 라이브러리만 쓴다.
"""
import os
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPERS = ROOT / "raw" / "papers"
SOURCE = ROOT / "raw" / ".papers-source"
OWN_DIRS = {"wiki", "raw", "eval", "examples", "scripts"}  # 위키가 만든 폴더


def find_pdfs(folder):
    for base, dirs, files in os.walk(folder):
        here = Path(base).resolve()
        dirs[:] = sorted(d for d in dirs if not d.startswith(".") and (here / d) != ROOT)
        for name in sorted(files):
            if name.lower().endswith(".pdf") and not name.startswith("."):
                yield Path(base) / name


def in_place():
    """논문 폴더 안에 바로 만든 위키인가."""
    return SOURCE.exists() and SOURCE.read_text(encoding="utf-8-sig").strip() == "."


def paper_files():
    """이 위키가 읽을 논문 PDF 전부. 바로 만든 위키면 raw/papers/ 밖의 PDF도 포함한다."""
    pdfs = [p for p in PAPERS.rglob("*") if p.suffix.lower() == ".pdf"]
    if in_place():
        for base, dirs, files in os.walk(ROOT):
            top = Path(base) == ROOT
            dirs[:] = [d for d in dirs if not d.startswith(".") and not (top and d in OWN_DIRS)]
            pdfs += [Path(base) / n for n in files if n.lower().endswith(".pdf") and not n.startswith(".")]
    return sorted(pdfs)


def same_file(a, b):
    if a.stat().st_size != b.stat().st_size:
        return False
    with a.open("rb") as fa, b.open("rb") as fb:
        while True:
            x, y = fa.read(1 << 20), fb.read(1 << 20)
            if x != y:
                return False
            if not x:
                return True


def target_for(src):
    """복사할 위치. 같은 내용이 이미 있으면 None."""
    out, n = PAPERS / src.name, 2
    while out.exists():
        if same_file(src, out):
            return None
        out = PAPERS / f"{src.stem}-{n}{src.suffix}"
        n += 1
    return out


def main():
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    if len(sys.argv) == 1 and in_place():
        print(f"이 폴더 자체가 논문 폴더입니다. 복사하지 않습니다. 논문 PDF {len(paper_files())}편")
        return 0
    if len(sys.argv) > 1:
        folder = Path(sys.argv[1].strip().strip("\"'")).expanduser()
    elif SOURCE.exists():
        folder = Path(SOURCE.read_text(encoding="utf-8-sig").strip())
    else:
        print(__doc__)
        return 1
    if not folder.is_dir():
        print(f"폴더를 찾지 못했습니다: {folder}")
        return 1
    folder = folder.resolve()
    if folder == ROOT or ROOT in folder.parents:
        print("위키 폴더 안의 폴더는 연결할 필요가 없습니다. PDF를 raw/papers/에 넣으면 됩니다.")
        return 1

    PAPERS.mkdir(parents=True, exist_ok=True)
    if not in_place():
        SOURCE.write_text(str(folder) + "\n", encoding="utf-8")
    copied = skipped = failed = 0
    for src in find_pdfs(folder):
        try:
            out = target_for(src)
            if out is None:
                skipped += 1
                continue
            shutil.copy2(src, out)
            copied += 1
        except OSError as e:
            print(f"  복사하지 못함: {src.name} ({e})")
            failed += 1
    print(f"내 논문 폴더: {folder}")
    print(f"새로 복사 {copied}편, 이미 있음 {skipped}편, 실패 {failed}편 -> raw/papers/ (원본은 그대로입니다)")
    if not copied and not skipped and not failed:
        print("이 폴더와 하위 폴더에 PDF가 없습니다.")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
