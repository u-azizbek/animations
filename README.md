# Animations & Presentations

A collection of Beamer slide decks built with LaTeX. Each topic lives in its own
isolated folder — sources, build artifacts, and PDF output are all separate.

---

## Project Structure

```
animations/
├── README.md
├── compile.sh              ← single shared build script
├── .gitignore
└── slides/
    ├── derivatives/        ← Calculus: Introduction to Derivatives
    │   ├── main.tex        ← LaTeX / Beamer source
    │   ├── build/          ← pdflatex artifacts (auto-generated, gitignored)
    │   └── out/            ← final PDF output
    └── <new-topic>/        ← add any future topic here
        ├── main.tex
        ├── build/
        └── out/
```

> **Rule:** only `main.tex` is hand-edited. Everything else is generated.

---

## Slide Decks

| Topic | Source | PDF |
|---|---|---|
| Basic Intro to Derivatives | `slides/derivatives/main.tex` | `slides/derivatives/out/main.pdf` |

---

## Requirements

A LaTeX distribution with `pdflatex` and the Beamer class:

| Platform | Install |
|---|---|
| **macOS** | `brew install --cask mactex` or [mactex.org](https://www.tug.org/mactex/) |
| **Linux** | `sudo apt install texlive-full` |
| **Windows** | [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/) |

Verify:
```bash
pdflatex --version
```

---

## How to Compile

Run from the **project root** (`animations/`):

```bash
bash compile.sh <topic>
```

**Examples:**
```bash
bash compile.sh derivatives
bash compile.sh integration
```

The script will:
1. Run two `pdflatex` passes (required to resolve TOC and cross-references)
2. Place all build artifacts in `slides/<topic>/build/` (kept out of your way)
3. Copy the final PDF to `slides/<topic>/out/main.pdf`
4. Open the PDF automatically (macOS & Linux)

---

## Adding a New Topic

1. Create `slides/<topic>/main.tex` with your Beamer content
2. Run `bash compile.sh <topic>` — `build/` and `out/` are created automatically

---

## How to View the PDF

- **macOS** — Opens automatically, or: `open slides/derivatives/out/main.pdf`
- **Linux** — `xdg-open slides/derivatives/out/main.pdf`
- **VS Code** — Install [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop):
  1. Open any `main.tex`
  2. `Cmd+Alt+B` to build · `Cmd+Alt+V` for live side-by-side PDF preview
