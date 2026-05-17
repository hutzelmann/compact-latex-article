#!/bin/sh
set -eu

latexmk -pdf -output-directory=build -auxdir=build/aux $(grep -rl '\\documentclass' *.tex | head -1)
