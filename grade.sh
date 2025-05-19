#!/bin/tcsh

echo "INCLUDE tech.lib" > cds.lib
echo "DEFINE ece720t7 ./ece720t7" >> cds.lib

cp ~/ece720t7-f24/labs-admin/lab1-sol/grade_*.sh .
cp ~/ece720t7-f24/labs-admin/lab1-sol/asic/*.runset asic/

source env.csh

rm -f grade.csv
touch grade.csv

./grade_verilator.sh
./grade_fpga.sh
./grade_asic.sh
./grade_schematic.sh
./grade_lvs.sh
./grade_drc.sh
./grade_pex.sh
