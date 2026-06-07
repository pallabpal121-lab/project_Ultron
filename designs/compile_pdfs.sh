#!/bin/bash
set -e

# Create a clean build area
rm -rf /home/pallab-pal/eda/designs/Thesis_Build
mkdir -p /home/pallab-pal/eda/designs/Thesis_Build

# Copy the required directories
cp -r /home/pallab-pal/eda/Thesis_2026/90_Latex_Source_And_Build /home/pallab-pal/eda/designs/Thesis_Build/
cp -r /home/pallab-pal/eda/Thesis_2026/New_image /home/pallab-pal/eda/designs/Thesis_Build/
cp -r /home/pallab-pal/eda/Thesis_2026/image /home/pallab-pal/eda/designs/Thesis_Build/
cp -r /home/pallab-pal/eda/Thesis_2026/07_reference_documents /home/pallab-pal/eda/designs/Thesis_Build/
cp -r /home/pallab-pal/eda/Thesis_2026/06_generated_reports /home/pallab-pal/eda/designs/Thesis_Build/

# Copy logo file and create symlinks for Tectonic
cp /home/pallab-pal/eda/Thesis_2026/iit_bhu_logo.png /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/
ln -sf /home/pallab-pal/eda/designs/Thesis_Build/image /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/image
ln -sf /home/pallab-pal/eda/designs/Thesis_Build/New_image /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/New_image
ln -sf /home/pallab-pal/eda/designs/Thesis_Build/06_generated_reports /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/06_generated_reports

# Copy Beamer/slides source to .tex
cp /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/thesis_ppt_latex_code.txt /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build/thesis_ppt_latex_code.tex

cd /home/pallab-pal/eda/designs/Thesis_Build/90_Latex_Source_And_Build

# Run tectonic compilation
/home/pallab-pal/eda/designs/tectonic_temp/tectonic my_thesis_build.tex
/home/pallab-pal/eda/designs/tectonic_temp/tectonic IEEE_Research_Paper.tex
/home/pallab-pal/eda/designs/tectonic_temp/tectonic thesis_ppt_latex_code.tex

# Copy output PDFs back to destinations
mkdir -p /home/pallab-pal/eda/Thesis_2026/00_Final_Documents
cp my_thesis_build.pdf /home/pallab-pal/eda/Thesis_2026/00_Final_Documents/my_thesis.pdf
cp IEEE_Research_Paper.pdf /home/pallab-pal/eda/Thesis_2026/00_Final_Documents/IEEE_Research_Paper.pdf
cp IEEE_Research_Paper.pdf /home/pallab-pal/eda/Thesis_2026/90_Latex_Source_And_Build/IEEE_Research_Paper.pdf
cp thesis_ppt_latex_code.pdf /home/pallab-pal/eda/Thesis_2026/00_Final_Documents/thesis_ppt.pdf
cp thesis_ppt_latex_code.pdf /home/pallab-pal/eda/Thesis_2026/thesis_ppt.pdf

echo "PDFs compiled and copied successfully!"
