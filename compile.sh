# --------------------------------------------
# -- Compiling instructions for LaTeX document
# --------------------------------------------
#
# Step 1: Clean old temporary files (Optional but recommended)
rm -f *.aux *.bbl *.bcf *.blg *.log *.run.xml *.toc *.lof *.lot *.out

# Step 2: First pass with XeLaTeX
xelatex -interaction=nonstopmode main.tex

# Step 3: Process the Bibliography
biber main

# Step 4: Second pass with XeLaTeX
xelatex -interaction=nonstopmode main.tex

# Step 5: Final pass with XeLaTeX
xelatex -interaction=nonstopmode main.tex

