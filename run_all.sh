#!/bin/sh
# Runs all analysis scripts in order and copies the results to output/.
# In Docker, mount output/ to get the results on the host:
#   docker run --rm -v "$(pwd)/output:/app/output" insurance-pricing
set -e

python main.py
python validation.py
python features.py
python run_sql.py
python check_sql_cleaning.py

mkdir -p output/figures
cp ./*.pdf tariff_tables.csv output/
cp figures/*.png output/figures/
echo "Done. Results are in output/"
