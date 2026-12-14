#!/usr/bin/env python3
"""Build the accompanying paper from main.md. No private configuration."""
from pathlib import Path
import argparse
import hashlib
import os
import re
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent

def rendered(md):
    # Shift the manually numbered headings after treating the front matter separately.
    cmd = ["pandoc", "--from=markdown+tex_math_dollars-implicit_figures-raw_tex",
           "--to=latex", "--wrap=none", "--ascii", "--shift-heading-level-by=-1"]
    return subprocess.run(cmd, input=md, encoding="utf-8", check=True,
                          stdout=subprocess.PIPE).stdout.strip()

def source():
    title, author, abstract, disclosure, body = (HERE / "main.md").read_text(
        encoding="utf-8").split("\n\n", 4)
    title = title.removeprefix("# ")
    author = author.strip("*")
    if not abstract.startswith("**Abstract.") or not disclosure.startswith("**Research disclosure."):
        raise ValueError("Unexpected front matter")
    content = rendered(body).replace(r" \(\square\)", r"~\(\square\)")
    for head in ("4. Theorem B", "10. Methods and scope of verification"):
        title_cmd = r"\section{" + head + "}"
        content = content.replace(title_cmd, "\\clearpage\n" + title_cmd)
    for anchor in (r"\subsection{6.3. Which bases may be released}", "Here are two denser examples."):
        content = content.replace(anchor, "\\clearpage\n" + anchor)
    if re.findall(r"\\tag\{(\d+)\}", content) != [str(i) for i in range(1, 14)]:
        raise ValueError("Missing or out-of-order display")
    # Provide internal links from bracketed references and uniform lemma headings.
    content, refs = content.split(r"\section{References}", 1)
    keys = re.findall(r"^\{\[\}([A-Za-z]+)\{\]\}", refs, re.M)
    if len(set(keys)) != 9:
        raise ValueError("Unexpected bibliography")
    for key in keys:
        begin = "{[}" + key
        m = re.compile(re.escape(begin) + r"([^{}]*?)\{\]\}")
        content, n = m.subn(lambda match: r"\hyperlink{ref-" + key + "}{" + match[0] + "}", content)
        if not n:
            raise ValueError(f"Uncited reference {key}")
        refs = refs.replace(begin + "{]}", r"\hypertarget{ref-" + key + r"}{\textbf{" + begin + "{]}}}")
    content = re.sub(r"(?m)^\\textbf\{(Lemma |Corollary |Theorem )([^}]+)\}",
                     r"\\textcolor{deep}{\\textbf{\1\2}}", content)
    refs = refs.replace(r"\label{references}", r"\label{references}\raggedright")
    content += r"\section{References}" + refs
    heading = rendered(title).replace(" triangle packing", r" triangle\\packing").replace(
        " conjecture under", r" conjecture\\under")
    parts = dict(TITLE=title, HEAD=heading, AUTHOR=author, ABSTRACT=rendered(abstract),
                 DISCLOSURE=rendered(disclosure), BODY=content)
    template = (HERE / "layout.tex").read_text(encoding="utf-8")
    return re.sub(r"@@([A-Z]+)@@", lambda m: parts[m[1]], template)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--only-cached", action="store_true", help="require local Tectonic resources")
    p.add_argument("--check", action="store_true", help="check generated TeX, keep the source tree unchanged")
    p.add_argument("--out", type=Path, help="output directory (a temporary folder by default with --check)")
    args = p.parse_args()
    tex = source().encode("utf-8")
    if args.check and tex != (HERE / "main.tex").read_bytes():
        raise ValueError("Generated main.tex differs. Use the documented Pandoc version.")
    dest = args.out or (None if args.check else HERE)
    if args.check and dest and dest.resolve() == HERE:
        p.error("Use a separate --out directory with --check.")
    with tempfile.TemporaryDirectory(prefix="tuza-paper-") as tmp:
        root = Path(tmp)
        (root / "main.tex").write_bytes(tex)
        env = dict(os.environ, SOURCE_DATE_EPOCH="1797206400")
        cmd = ["tectonic", "--untrusted", "--keep-logs"]
        if args.only_cached:
            cmd.append("--only-cached")
        subprocess.run(cmd + ["main.tex"], check=True, cwd=root, env=env)
        log = (root / "main.log").read_text(encoding="utf-8", errors="replace")
        for token in ("Missing character:", "Overfull \\hbox", "Overfull \\vbox",
                      "undefined references", "multiply defined", "undefined citations"):
            if token in log:
                raise ValueError("Inspect the typesetting log. " + token)
        for name in ("main.tex", "main.pdf"):
            f = root / name
            if f.stat().st_size < 1000:
                raise ValueError("Missing output " + name)
            print(hashlib.sha256(f.read_bytes()).hexdigest(), name)
            if dest:
                dest.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(f, dest / name)

if __name__ == "__main__":
    main()
