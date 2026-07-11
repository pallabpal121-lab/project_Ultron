#!/bin/bash
docker run --rm -v /home/pallab-pal/eda:/home/pallab-pal/eda -w "$PWD" texlive/texlive latexmk -pdf -interaction=nonstopmode my_thesis_build.tex
