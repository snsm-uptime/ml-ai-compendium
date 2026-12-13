"""Print, one per line, the 1-based numbers of slides whose XML holds an equation (m:oMath).

Usage: pptx_math.py <file.pptx>
"""

import sys

from pptx import Presentation


def main(path: str) -> None:
    prs = Presentation(path)
    for n, slide in enumerate(prs.slides, start=1):
        if b"oMath" in slide.part.blob:
            print(n)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: pptx_math.py <file.pptx>")
    main(sys.argv[1])
