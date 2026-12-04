#!/bin/bash

# Re-exports the CVs. Run this after editing the SVGs or the Typst source.

script_folder="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

cd $script_folder

inkscape ./CV_fr.svg --export-type=pdf --export-filename=./CV_fr.pdf
inkscape ./CV_en.svg --export-type=pdf --export-filename=./CV_en.pdf

typst compile ./CV_ATS_Bontinck_fr.typ
