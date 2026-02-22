#!/usr/local/bin/tcsh -f
#--------------------------------------------------
#     ECE595Z, Spring 2010
#     Script to run ESPRESSO with different optimization options
#     Author: Anand Raghunathan
#--------------------------------------------------

#####################
#  Benchmark circuits
#####################

set CKTS=(alu4.pla cordic.pla apex1.pla apex2.pla risc.pla bc0.pla ibm.pla pdc.pla)

##############################################################
#  Loop through the benchmarks, running ESPRESSO with
#  different options and collect statistics at each step
##############################################################
foreach i($CKTS)
	echo
	echo --------------------- $i ----------------------
	espresso -Dstats $i > $i.init.stats
#################
# SKIP EXAMPLES THAT TAKE TOO LONG IN EXACT MODE
#################
	if($i == "ibm.pla") then
	    echo "Skipping Exact minimization...."
	else
	    echo "Exact minimization...."
	    time espresso -Dexact $i > $i.exact
	    espresso -Dstats $i.exact > $i.exact.stats
	endif
	echo "Heuristic minimization with output phase optimization...."
	time espresso -Dopo $i > $i.opo
	espresso -Dstats $i.opo > $i.opo.stats
	echo "Heuristic multi-output minimization...."
	time espresso $i > $i.heuristic
	espresso -Dstats $i.heuristic > $i.heuristic.stats
	echo "Fast heuristic minimization...."
	time espresso -efast $i > $i.fast
	espresso -Dstats $i.fast > $i.fast.stats
	echo "Heuristic single-output minimization...."
	time espresso -Dso $i > $i.so
	espresso -Dstats $i.so > $i.so.stats

	echo "Results:"
	echo "-------"
	grep "ON-*" $i.*.stats
	echo ----------------------------------------------

end

exit
