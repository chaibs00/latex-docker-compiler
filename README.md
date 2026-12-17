<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:0b2545,100:00529b&height=200&section=header&text=latex-docker-template&fontSize=44&fontColor=ffffff&fontAlignY=38&animation=fadeIn&desc=Compile%20LaTeX%20locally%20with%20Docker&descSize=18&descAlignY=60" alt="latex-docker-template" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/LaTeX-TeX%20Live-00529B?style=flat-square&logo=latex&logoColor=white" alt="LaTeX">
  <img src="https://img.shields.io/badge/Docker-Compose-00529B?style=flat-square&logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/build-latexmk-0b2545?style=flat-square" alt="latexmk">
  <img src="https://img.shields.io/badge/license-MIT-0b2545?style=flat-square" alt="MIT">
</p>

<br>

A ready-to-use template for writing LaTeX reports **locally**, compiled inside Docker.
No TeX installation on your machine, no build timeouts, and a clean project where only the PDF lands in `build/`.

<p align="center">
  <img src="preview.png" alt="Example output" width="90%">
</p>


<br>

## Quick Start

### 1. Clone the repository 

```bash
git clone https://github.com/<your-username>/latex-docker-template.git my-report
cd my-report
```

### 2. Write your report 

- Edit `src/main.tex` and add your chapters in `src/chapters/`.
- Put images in `src/assets/figures/`.


### 3. Compile with Docker 

- Your PDF will be ready at `build/main.pdf`.

```bash
# First time: build the image and compile
docker compose -f docker/docker-compose.yml up --build latex

# While writing: recompile on every save (continuous compile)
docker compose -f docker/docker-compose.yml up latex-watch
```

> The first build take few minutes to downloads the TeX Live image (~5 GB). Every build after that takes a few seconds.

### 4. Stop everything and clear cache 

- Use it when you are done or when a build gets stuck.

```bash
# Stop all containers and remove the build cache
docker compose -f docker/docker-compose.yml --profile watch down -v
```

> Run only one of `latex` or `latex-watch` at a time. They share the same build cache.

<br>

## Project Structure

```bash
latex-docker-template/
├── docker/
│   ├── Dockerfile            # TeX Live image + latexmk entrypoint
│   └── docker-compose.yml    # latex (one-time) and latex-watch (continuous)
├── src/
│   ├── assets/
│   │   ├── logo.png          # optional, shown on the cover
│   │   └── figures/          # images for the report
│   ├── chapters/             # one .tex file per chapter
│   └── main.tex              # entry point
├── build/
│   └── main.pdf              # output (generated)
├── docs/                     # README images
├── .latexmkrc                # build settings
└── LICENSE
```

<br>

## Writing Your Report

| Task | How |
|------|-----|
| Change the title | Edit `\projectname` in `src/main.tex` |
| Add a chapter | Create `src/chapters/03-name.tex`, then `\include{chapters/03-name}` in `main.tex` |
| Add a figure | Drop it in `src/assets/figures/`, use `\includegraphics{name.png}` |
| Add a logo | Save it as `src/assets/logo.png`, it appears on the cover automatically |

<br>

## Configuration

<details>
<summary><b>Build settings</b> (<code>.latexmkrc</code>)</summary>
<br>

| Need | Change |
|------|--------|
| XeLaTeX | `$pdf_mode = 5;` and define `$xelatex` instead of `$pdflatex` |
| `minted` package | Add `-shell-escape` to the engine command |
| SyncTeX (click-to-jump) | Add `-synctex=1` to the engine command |
| Different entry file | `@default_files = ('other.tex');` |

</details>


<details>
<summary><b>Troubleshooting</b></summary>
<br>

| Problem | Fix |
|---------|-----|
| `Volume ... is still in use` | Use the reset command with `--profile watch` |
| Build stuck or strange errors | Reset, then run watch mode again |
| Slow builds on Windows | Keep the project inside WSL (`\\wsl$\...`), not on `C:\` |
| Can't delete `build/` on Linux | Files are owned by root: `sudo rm -rf build/*` |

</details>

<br>

## License

Released under the [MIT License](LICENSE).