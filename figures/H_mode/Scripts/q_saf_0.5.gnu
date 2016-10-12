set grid
set border 4095 front linetype -1 linewidth 1.0
set terminal wxt
set style line 1 lc rgb "#7297E6" lt 1 lw 1 pt 7 ps 0.5;
plot \
 "Data/q_saf.dat" using 1:2 title "q_saf" with linespoints linestyle 1

pause -1
