# Curriculum vitae

[Download my CV](https://github.com/MarkHedleyJones/CV/raw/main/MarkHedleyJones-CV.pdf)

## Build the CV

Edit [the Markdown source](.source/MarkHedleyJones-CV.md). The [LuaLaTeX template](.source/MarkHedleyJones-CV.tex) controls the layout. To regenerate `MarkHedleyJones-CV.pdf`, run this from the repository root:

    ./.source/build.sh

The build uses LuaLaTeX with the `markdown`, `fontspec`, `geometry`, `microtype`, `enumitem`, `xcolor` and `hyperref` packages, Latin Modern Roman and Poppler's `pdfinfo`.

To build the CV and copy the same PDF and a first-page preview into a local checkout of the website, supply its path:

    ./.source/build.sh --website ../markhedleyjones.github.io

The preview uses Poppler's `pdftoppm` and ImageMagick's `magick`. The command updates local files only.

## Older layouts

The earlier `sidebar.tex` and `singlecol-ats.tex` designs have separate dependencies:

* XeLaTeX
* The **Inter** font
* TeX packages: `fontspec`, `fontawesome5`, `tikz`, `enumitem`, `ragged2e`, `eso-pic`, `textpos`, `microtype`, `tcolorbox`

On Fedora:

    sudo dnf install texlive-xetex texlive-fontawesome5 texlive-microtype texlive-tcolorbox texlive-textpos rsms-inter-fonts
