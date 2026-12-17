# latex-docker-template

![LaTeX](https://img.shields.io/badge/LaTeX-TeX%20Live-008080?style=flat-square&logo=latex)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=flat-square&logo=docker&logoColor=white)
![Build](https://img.shields.io/badge/build-latexmk-blue?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-green?style=flat-square)

Compile LaTeX locally with Docker. No TeX installation on the host, no Overleaf timeouts.
One-time and watch-mode builds with `latexmk`, a clean `src/` / `build/` layout, and auxiliary files kept out of your project.

## Project Structure

```
latex-docker-template/
├── docker/
│   ├── Dockerfile            # TeX Live image + latexmk entrypoint
│   └── docker-compose.yml    # latex (one-time) and latex-watch (continuous) services
├── src/
│   ├── assets/               # logo.png (optional), figures/
│   ├── chapters/             # one .tex file per chapter
│   └── main.tex              # entry point
├── build/
│   └── main.pdf              # output (generated)
├── .latexmkrc                # build settings
├── .gitignore
└── LICENSE
```

## Build Pipeline

```mermaid
flowchart LR
    A[src/] -->|mounted volume| B[Docker container<br/>TeX Live + latexmk]
    B -->|aux files| C[(Docker volume<br/>latex-aux)]
    B -->|PDF only| D[build/main.pdf]
```

## Requirements

| Tool           | Version |
|----------------|---------|
| Docker         | 20.10+  |
| Docker Compose | v2      |
| Disk space     | ~5 GB (full TeX Live image) |

## Quick Start

```bash
git clone https://github.com/<your-username>/latex-docker-template.git my-report
cd my-report
docker compose -f docker/docker-compose.yml up --build latex
```

Open `build/main.pdf`. All commands below are run from the project root.

## Setup

Run once, the first time or after changing the `Dockerfile`. It builds the image and compiles the report once.

```bash
# Build the image and compile once
docker compose -f docker/docker-compose.yml up --build latex
```

## One-Time Compile

Compiles `src/main.tex` once, writes `build/main.pdf`, then the container stops. Re-run it after each change.

```bash
# Compile once
docker compose -f docker/docker-compose.yml up latex
```

## Continuous Compile

Watches `src/` and recompiles on every save. `build/main.pdf` updates automatically. Recommended while writing.

```bash
# Start watch mode (Ctrl+C to stop)
docker compose -f docker/docker-compose.yml up latex-watch
```

## Stop and Reset

Stops all containers and deletes the build cache volume. Use it when you are done, or when a build gets stuck or broken.

```bash
# Stop everything and remove the build cache
docker compose -f docker/docker-compose.yml --profile watch down -v
```

## Notes

| Rule | Reason |
|------|--------|
| Run only one of `latex` or `latex-watch` at a time | Both share the same build cache volume |
| Keep `--profile watch` in the reset command | Otherwise `latex-watch` is skipped and the volume stays in use |
| Paths in `.tex` files are relative to `src/` | e.g. `\includegraphics{figures/diagram.png}` |
| Add a logo at `src/assets/logo.png` | It appears on the cover page automatically |

## Configuration

| Need | Change in `.latexmkrc` |
|------|------------------------|
| XeLaTeX | `$pdf_mode = 5;` and define `$xelatex` instead of `$pdflatex` |
| `minted` package | Add `-shell-escape` to the engine command |
| SyncTeX (click-to-jump in VS Code) | Add `-synctex=1` to the engine command |
| Different entry file | `@default_files = ('other.tex');` |

## License

[MIT](LICENSE)
