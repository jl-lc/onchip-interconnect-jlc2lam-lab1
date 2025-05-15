#!/bin/tcsh

echo "INCLUDE tech.lib" > cds.lib
echo "DEFINE ece720t7 ./ece720t7" >> cds.lib

source env_fixed.csh

./grade_verilator.csh
./grade_fpga.csh
./grade_asic.csh

#TODO still need to port these
#./grade_schematic.csh
#./grade_lvs.csh
#./grade_drc.csh
#./grade_pex.csh
