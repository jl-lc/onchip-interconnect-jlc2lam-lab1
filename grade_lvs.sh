#!/bin/tcsh

make lvs-step

# Check LVS output
set lvs_clean = `cat fullcustom/cmdline.lvs.txt | grep -c "LVS completed. CORRECT"`

if ( $lvs_clean == 1 ) then
    set lvs = 15
else
    set lvs = 0
endif

# max15
echo "If you see 'LVS_GRADE,15' then you're good! :)"
echo "GRADE,$lvs" | tee -a grade.csv
