#!/bin/tcsh

#Execute the simulation
make verilator-sim

#Compare simulation output with golden data and count differences
set sim_diff = `diff sim/output.hex data/golden.hex | wc -l`

#Perform linting and redirect both stdout and stderr to lint.txt
verilator -Wall --lint-only rtl/torus_xbar_1b >& lint.txt

#Count the number of "Error" lines in the lint output
set lint_errors = `cat lint.txt | grep "Error" | wc -l`

#Grade simulation: 10 if no differences, 0 otherwise
if ( $sim_diff > 0 ) then
    set sim_grade = 0
else
    set sim_grade = 10
endif

#Grade linting: 5 if no errors, 0 otherwise
if ( $lint_errors > 0 ) then
    set lint_grade = 0
else
    set lint_grade = 5
endif

#Output the grades in CSV format
echo "If you see 'GRADE,10,5' then you're good! :)"
echo "GRADE,$sim_grade,$lint_grade" | tee -a grade.csv

#Clean up the temporary lint file
rm lint.txt
