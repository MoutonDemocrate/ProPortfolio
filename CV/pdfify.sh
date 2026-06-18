#!/bin/bash

script_folder="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

cd $script_folder

inkscape --file=./CV_fr.svg --without-gui --export-pdf=./CV_fr.pdf
inkscape --file=./CV_en.svg --without-gui --export-pdf=./CV_en.pdf
