FROM texlive/texlive:latest

WORKDIR /workdir/src

ENTRYPOINT ["latexmk"]
CMD ["-r", "/workdir/.latexmkrc"]
