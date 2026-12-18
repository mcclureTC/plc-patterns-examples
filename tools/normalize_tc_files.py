"""Write TwinCAT object files the way XAE writes them.

XAE has one layout for a .TcPOU, .TcIO, .TcDUT or .TcGVL file. A file written
by anything else (a script, a text editor, a merge) is rewritten into that
layout the first time XAE saves it, and a one-line change then shows up in
Git as a change to the whole file.

This script puts every such file in the repository into XAE's layout, so the
first real edit gives a small diff:

  * a UTF-8 byte-order mark at the start, Windows line endings, no line break
    after the last line
  * folders in alphabetical order
  * methods, properties, actions and transitions in one alphabetical list
    (letter case ignored)
  * the ProductVersion that the XAE build writes

    python tools/normalize_tc_files.py            rewrite the files that differ
    python tools/normalize_tc_files.py --check    list them, change nothing; exit 1 if any

The layout was taken from files saved by XAE 3.1.4026.21.
"""

import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PRODUCT_VERSION = "3.1.4026.21"
KINDS = ("*.TcPOU", "*.TcIO", "*.TcDUT", "*.TcGVL")
MEMBER = ("Method", "Property", "Action", "Transition")


def children(body):
    """Cut the inside of a POU or Itf element into its direct children, in order.

    -> (head, [(tag, name, text)], tail). Children are the elements indented
    four spaces; head is everything before the first Folder or member.
    """
    start = re.compile(r"^    <(Folder|" + "|".join(MEMBER) + r") Name=\"([^\"]*)\"", re.M)
    found = list(start.finditer(body))
    if not found:
        return body, [], ""
    items = []
    for index, m in enumerate(found):
        end = found[index + 1].start() if index + 1 < len(found) else None
        text = body[m.start():end]
        if end is None:                                   # the last child: stop at its own closing tag
            tag = m.group(1)
            close = text.find("/>") + 2 if tag == "Folder" else text.find(f"\n    </{tag}>") + len(f"\n    </{tag}>")
            close = text.find("\n", close - 1) + 1 if "\n" in text[close - 1:] else len(text)
            tail = text[close:]
            text = text[:close]
        items.append((m.group(1), m.group(2), text))
    return body[:found[0].start()], items, tail


def normalize(text):
    text = text.lstrip("\ufeff").replace("\r\n", "\n")
    if re.search(r"<TcPlcObject [^>]*ProductVersion=", text):
        text = re.sub(r'(<TcPlcObject [^>]*ProductVersion=")[^"]*(")', r"\g<1>" + PRODUCT_VERSION + r"\g<2>", text, count=1)
    else:
        text = re.sub(r"(<TcPlcObject Version=\"[^\"]*\")", r'\g<1> ProductVersion="' + PRODUCT_VERSION + '"', text, count=1)
    outer = re.search(r"^  <(POU|Itf) [^>]*>\n", text, re.M)
    if outer:
        closing = text.rindex(f"  </{outer.group(1)}>")
        head, items, tail = children(text[outer.end():closing])
        folders = sorted((i for i in items if i[0] == "Folder"), key=lambda i: i[1].lower())
        members = sorted((i for i in items if i[0] != "Folder"), key=lambda i: i[1].lower())
        text = text[:outer.end()] + head + "".join(i[2] for i in folders + members) + tail + text[closing:]
    return "\ufeff" + text.rstrip("\n").replace("\n", "\r\n")


def main():
    check = "--check" in sys.argv
    differ = []
    for kind in KINDS:
        for path in glob.glob(os.path.join(ROOT, "**", kind), recursive=True):
            old = open(path, encoding="utf-8", newline="").read()
            new = normalize(old)
            if new != old:
                differ.append(os.path.relpath(path, ROOT))
                if not check:
                    with open(path, "w", encoding="utf-8", newline="") as out:
                        out.write(new)
    print(f"{len(differ)} file(s) {'differ from' if check else 'rewritten in'} XAE's layout.")
    if check:
        for path in sorted(differ)[:40]:
            print("   ", path)
        sys.exit(1 if differ else 0)


if __name__ == "__main__":
    main()
