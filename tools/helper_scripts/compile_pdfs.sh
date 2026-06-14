#!/bin/bash
set -e

# Create a clean build area
rm -rf /home/pallab-pal/eda/design/Thesis_Build
mkdir -p /home/pallab-pal/eda/design/Thesis_Build

# Copy the required directories from documents/
cp -r /home/pallab-pal/eda/documents/latex_source_and_build /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build
cp -r /home/pallab-pal/eda/documents/new_images /home/pallab-pal/eda/design/Thesis_Build/New_image
cp -r /home/pallab-pal/eda/documents/images /home/pallab-pal/eda/design/Thesis_Build/image
cp -r /home/pallab-pal/eda/documents/reference_documents /home/pallab-pal/eda/design/Thesis_Build/07_reference_documents
mkdir -p /home/pallab-pal/eda/design/Thesis_Build/06_generated_reports

# Copy logo file and create symlinks for Tectonic
cp /home/pallab-pal/eda/documents/latex_source_and_build/iit_bhu_logo.png /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/
ln -sf /home/pallab-pal/eda/design/Thesis_Build/image /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/image
ln -sf /home/pallab-pal/eda/design/Thesis_Build/New_image /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/New_image
ln -sf /home/pallab-pal/eda/design/Thesis_Build/06_generated_reports /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/06_generated_reports

# Copy Beamer/slides source to .tex
cp /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/thesis_ppt_latex_code.txt /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/thesis_ppt_latex_code.tex

cd /home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build

# Run tectonic compilation
/home/pallab-pal/eda/tools/tectonic_temp/tectonic my_thesis_build.tex
/home/pallab-pal/eda/tools/tectonic_temp/tectonic IEEE_Research_Paper.tex
/home/pallab-pal/eda/tools/tectonic_temp/tectonic thesis_ppt_latex_code.tex

# Copy output PDFs back to documents destinations
mkdir -p /home/pallab-pal/eda/documents/final_documents
cp my_thesis_build.pdf /home/pallab-pal/eda/documents/final_documents/my_thesis.pdf
cp IEEE_Research_Paper.pdf /home/pallab-pal/eda/documents/final_documents/IEEE_Research_Paper.pdf
cp IEEE_Research_Paper.pdf /home/pallab-pal/eda/documents/latex_source_and_build/IEEE_Research_Paper.pdf
cp thesis_ppt_latex_code.pdf /home/pallab-pal/eda/documents/final_documents/thesis_ppt.pdf

echo "PDFs compiled and copied successfully!"
