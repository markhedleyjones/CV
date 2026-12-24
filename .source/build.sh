#!/usr/bin/env bash
# Build the public CV. Optionally refresh a local website checkout.
set -euo pipefail

if [[ $# == 0 || $1 == --website ]]; then
	website=
	if (($#)); then
		if [[ $# != 2 || ! -d "$2/docs/media/about" ]]; then
			echo "Usage: $0 [--website PATH_TO_WEBSITE]" >&2
			exit 2
		fi
		website=$(realpath "$2/docs/media/about")
	fi

	cd "$(dirname "$0")"
	name=MarkHedleyJones-CV
	build=$(mktemp -d "$PWD/.cv-build.XXXXXXXX")
	trap 'rm -rf -- "$build"' EXIT
	cp "$name.md" "$name.tex" "$build/"
	(
		cd "$build"
		for pass in 1 2; do
			lualatex -interaction=nonstopmode -halt-on-error "$name.tex" >build.log || {
				tail -30 build.log >&2
				exit 1
			}
		done
		if grep -E 'Overfull|Missing character|LaTeX Warning:.*undefined' "$name.log"; then
			exit 1
		fi
		pdfinfo "$name.pdf" | grep -E '^Pages: +2$'
		if [[ -n "$website" ]]; then
			pdftoppm -png -singlefile -scale-to-x 800 -scale-to-y 1132 "$name.pdf" page
			magick page.png -strip -define webp:lossless=true -define webp:method=6 cv-thumb.webp
		fi
	)
	install -m 644 "$build/$name.pdf" "../$name.pdf"
	if [[ -n "$website" ]]; then
		install -m 644 "../$name.pdf" "$build/cv-thumb.webp" "$website/"
	fi
	exit 0
fi

# Preview an older XeLaTeX design by name.
name="${1%.tex}"
cd "$(dirname "$0")"
xelatex -interaction=nonstopmode -halt-on-error "$name.tex" >/tmp/"$name".log 2>&1 || {
	echo "FAILED"
	tail -30 /tmp/"$name".log
	exit 1
}
xelatex -interaction=nonstopmode -halt-on-error "$name.tex" >/tmp/"$name".log 2>&1
echo "pages: $(pdfinfo "$name.pdf" | awk '/Pages/{print $2}')"
grep -iE 'overfull|underfull' /tmp/"$name".log | head -8 || true
rm -f "$name".aux "$name".log "$name".out
rm -f /tmp/"${name}"_p*.png
pdftoppm -png -r 120 "$name.pdf" /tmp/"${name}"_p
ls /tmp/"${name}"_p*.png
