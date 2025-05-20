#!/bin/tcsh

#Run the FPGA synthesis/implementation
make fpga-run

#Change to the FPGA directory
cd fpga

#Extract golden and synthesized utilization data
set gold_lut  = `cat fpga-par-utilization.golden.txt | grep "Slice LUTs"    | head -n 1 | cut -d"|" -f 3 | sed 's/ //g'`
set gold_ff   = `cat fpga-par-utilization.golden.txt | grep "Slice Registers" | head -n 1 | cut -d"|" -f 3 | sed 's/ //g'`
set synth_lut = `cat fpga-par-utilization.txt        | grep "Slice LUTs"    | head -n 1 | cut -d"|" -f 3 | sed 's/ //g'`
set synth_ff  = `cat fpga-par-utilization.txt        | grep "Slice Registers" | head -n 1 | cut -d"|" -f 3 | sed 's/ //g'`

#Change back to the parent directory
cd ..

#Calculate percentage differences using expr
set diff_lut = `expr 100 \* \( $synth_lut - $gold_lut \) / \( 1 + $gold_lut \)`
set diff_ff  = `expr 100 \* \( $synth_ff - $gold_ff \) / \( 1 + $gold_ff \)`

#Determine utilization grade
set util = 0 # Default to 0
if ( $synth_lut == 0 || $diff_lut > 2 || $diff_ff > 2 ) then
    set util = 0
else
    set util = 10
endif

#Output the grade
echo "If you see 'GRADE,10' then you're good! :)"
echo "GRADE,$util" | tee -a grade.csv
