#!/bin/bash
docker run --rm -v "$PWD":/workdir -w /workdir texlive/texlive latexmk -pdf my_thesis_build.tex
