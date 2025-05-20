#!/bin/tcsh

make drc-step

# Check if it is OK
set drc_clean = `cat fullcustom/cmdline.drc.txt | grep -c -- "--- TOTAL RESULTS GENERATED"`

if ( $drc_clean == 1 ) then
    set drc = 10
else
    set drc = 0
endif

# max 10
echo "If you see 'DRC_GRADE,10' then you're good! :)"
echo "GRADE,$drc" | tee -a grade.csv
