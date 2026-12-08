"""Assemble the folders to hand to each person (untrusted tool). Run from anywhere:

    python eval/packets/build.py

Writes eval/packets/out/{A1,A2,baseline-LLM,nguoi-duyet}/ (git ignores `out/`). Annotator and baseline folders
may never contain an answer key, a review sheet or project data: the script fails if one slips in.
"""
import pathlib
import shutil
import sys

sys.stdout.reconfigure(encoding="utf-8")
ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "eval" / "packets" / "out"
R, RAW = "docs/review/", "data/raw/"

LAW44 = [RAW + "congbao-559-560-44-2019-QH14.pdf"]
L2_PDF = LAW44 + [RAW + n for n in (
    "congbao-255-256-24-2020-ND-CP.pdf", "congbao-301-66.18-2026-NQ-CP.pdf", "congbao-849-850-206-2025-QH15.pdf",
    "congbao-861-862-98-2020-ND-CP.pdf", "congbao-863-864-98-2020-ND-CP.pdf", "congbao-231-232-17-2022-ND-CP.pdf",
    "congbao-233-234-17-2022-ND-CP.pdf", "congbao-375-376-24-2025-ND-CP.pdf", "congbao-213-90-2026-ND-CP.pdf",
    "congbao-603-604-64-2025-QH15.pdf", "congbao-955-956-87-2025-QH15.pdf")]


def annotator(who):
    # Round 1: Level 1 only. The Level 2 sheet is sent after task 1 is returned.
    return [R + "huong-dan-gan-nhan.md", R + "mau-dong-y-tham-gia.md", R + f"phieu-tinh-huong-{who}.md"] + LAW44


PACKETS = {
    "A1": annotator("A1"),
    "A2": annotator("A2"),
    "A-level2-gui-sau": [R + "gioi-thieu-level-2.md", R + "phieu-level2-dot1.md"] + L2_PDF,
    "baseline-LLM": ["eval/baseline/README.md", "eval/baseline/prompt-law44.txt", "eval/baseline/prompt-level2.txt"] + L2_PDF,
    "nguoi-duyet": [R + n for n in ("viec-can-nguoi.md", "gioi-thieu-level-2.md", "huong-dan-doi-chieu.md",
                                    "phieu-nq66-mau.md")]
    + ["data/level2/" + n for n in ("alcohol-s1.md", "alcohol-s2.md", "alcohol-s2b.md", "alcohol-s3.md",
                                    "nq66-ung-vien.md")]
    + ["docs/corpus-level2.md"] + L2_PDF + [RAW + "congbao-703-704-105-2017-ND-CP.pdf"],
}
FORBIDDEN = ("key", "duyet-ban-dich", "ai-draft", "alcohol-s", "level2/", "corpus-level2", "ung-vien", "Laws/")


def main():
    missing = [f for files in PACKETS.values() for f in files if not (ROOT / f).is_file()]
    if missing:
        raise SystemExit("missing files:\n" + "\n".join(sorted(set(missing))))
    for name, files in PACKETS.items():
        if name != "nguoi-duyet":
            leaked = [f for f in files if any(x in f for x in FORBIDDEN)]
            if leaked:
                raise SystemExit(f"{name}: must not contain {leaked}")
        d = OUT / name
        if d.exists():
            shutil.rmtree(d)
        d.mkdir(parents=True)
        for f in files:
            shutil.copy2(ROOT / f, d / pathlib.Path(f).name)
        print(f"{name}: {len(files)} files")


if __name__ == "__main__":
    main()
