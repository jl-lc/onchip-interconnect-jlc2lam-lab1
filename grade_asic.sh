#!/bin/tcsh

#Run the ASIC flow
make asic-run

#Enter the results directory
cd asic

#Extract the "golden" area and the new area
set gold_area = `grep "torus_xbar_1b" asic-post-par-area.golden.rpt | tr -s ' ' | cut -d" " -f3`
set par_area  = `grep "torus_xbar_1b" asic-post-par-area.rpt        | tr -s ' ' | cut -d" " -f3`

#Compute percentage difference using bc (handles floats)
set diff_area = `echo "scale=4; 100 * ($par_area - $gold_area) / $gold_area" | bc`

#Determine utilization score (max 10)
if ( $par_area == 0 || `echo "$diff_area > 2" | bc` ) then
    set util = 0
else
    set util = 10
endif

cd ..

#Output the final grade
echo "If you see 'GRADE,10' then you're good! :)"
echo "GRADE,$util" | tee -a grade.csv
