# Force Prism/latexmk to use LuaLaTeX (needed for ctex/CJK)
$pdf_mode = 1;
$pdflatex = 'lualatex -interaction=nonstopmode -synctex=1 %O %S';

# If you prefer XeLaTeX instead, swap the line above for:
# $pdflatex = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';