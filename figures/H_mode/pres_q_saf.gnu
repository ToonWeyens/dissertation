#set grid
set border 4095 front linetype -1 linewidth 1.5;
set terminal epslatex size 10cm,8.5cm font 11;
set output "pres_q_saf_Hmode.tex"
#set terminal pdf size 10cm,8cm;
#set output "pres_q_saf_Hmode.pdf"

set lmargin at screen 0.1;
set rmargin at screen 0.9;
set bmargin at screen 0.15;
set tmargin at screen 0.99;
show margin

set nokey
set yzeroaxis
set xlabel "$s \\left[ \\hphantom{.}\\right]$"
set ylabel "$p \\left[ \\text{kpa} \\right]$"
set y2label "$q \\left[ \\hphantom{.}\\right]$"

scale_fac_pres=1000
scale_fac_q_saf=1

set style line 1 lc rgb "#7297E6" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 2 lc rgb "#67EB84" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 3 lc rgb "#F97A6D" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 4 lc rgb "#F9C96D" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 5 lc rgb "#1D4599" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 6 lc rgb "#11AD34" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 7 lc rgb "#E62B17" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 8 lc rgb "#E69F17" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 9 lc rgb "#2F3F60" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 10 lc rgb "#2F6C3D" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 11 lc rgb "#8F463F" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 12 lc rgb "#8F743F" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 13 lc rgb "#031A49" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 14 lc rgb "#025214" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 15 lc rgb "#6D0D03" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 16 lc rgb "#6D4903" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 17 lc rgb "#A9BDE6" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 18 lc rgb "#A6EBB5" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 19 lc rgb "#F9B7B0" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 20 lc rgb "#F9E0B0" lt 1 lw 3.5 pt 7 ps 0.5;

stats "Data/pres_4.0.dat" using 2 nooutput name 'Y_40_'
stats "Data/pres_2.0.dat" using 2 nooutput name 'Y_20_'
stats "Data/pres_1.5.dat" using 2 nooutput name 'Y_15_'
stats "Data/pres_1.0.dat" using 2 nooutput name 'Y_10_'
stats "Data/pres_0.8.dat" using 2 nooutput name 'Y_08_'
stats "Data/pres_0.7.dat" using 2 nooutput name 'Y_07_'
stats "Data/pres_0.6.dat" using 2 nooutput name 'Y_06_'
stats "Data/pres_0.5.dat" using 2 nooutput name 'Y_05_'
stats "Data/pres_0.4.dat" using 2 nooutput name 'Y_04_'
stats "Data/pres_0.3.dat" using 2 nooutput name 'Y_03_'

set xrange [-0.1:1]
set label sprintf("%.1f", 4.0) at -0.045,Y_40_max/scale_fac_pres center
set label sprintf("%.1f", 2.0) at -0.045,Y_20_max/scale_fac_pres center
set label sprintf("%.1f", 1.5) at -0.045,Y_15_max/scale_fac_pres center
set label sprintf("%.1f", 1.0) at -0.045,Y_10_max/scale_fac_pres center
#set label sprintf("%.1f", 0.8) at -0.045,Y_08_max/scale_fac_pres center
set label sprintf("%.1f", 0.7) at -0.045,Y_07_max/scale_fac_pres center
#set label sprintf("%.1f", 0.6) at -0.045,Y_06_max/scale_fac_pres center
set label sprintf("%.1f", 0.5) at -0.045,Y_05_max/scale_fac_pres center
#set label sprintf("%.1f", 0.4) at -0.045,Y_04_max/scale_fac_pres center
set label sprintf("%.1f", 0.3) at -0.045,Y_03_max/scale_fac_pres center

set xtics 0,0.2,1 nomirror
set ytics 0,10,40 nomirror
set yrange [0:43]

set y2tics 1,1,5 nomirror
set y2range [1:5.5]

plot \
 "Data/q_saf_4.0.dat" using ($1/99):($2/scale_fac_q_saf) title "4.0" with lines linestyle 1 axes x1y2, \
 "Data/q_saf_2.0.dat" using ($1/99):($2/scale_fac_q_saf) title "2.0" with lines linestyle 2 axes x1y2, \
 "Data/q_saf_1.5.dat" using ($1/99):($2/scale_fac_q_saf) title "1.5" with lines linestyle 3 axes x1y2, \
 "Data/q_saf_1.0.dat" using ($1/99):($2/scale_fac_q_saf) title "1.0" with lines linestyle 4 axes x1y2, \
 "Data/q_saf_0.8.dat" using ($1/99):($2/scale_fac_q_saf) title "0.8" with lines linestyle 5 axes x1y2, \
 "Data/q_saf_0.7.dat" using ($1/99):($2/scale_fac_q_saf) title "0.7" with lines linestyle 6 axes x1y2, \
 "Data/q_saf_0.6.dat" using ($1/99):($2/scale_fac_q_saf) title "0.6" with lines linestyle 7 axes x1y2, \
 "Data/q_saf_0.5.dat" using ($1/99):($2/scale_fac_q_saf) title "0.5" with lines linestyle 8 axes x1y2, \
 "Data/q_saf_0.4.dat" using ($1/99):($2/scale_fac_q_saf) title "0.4" with lines linestyle 9 axes x1y2, \
 "Data/q_saf_0.3.dat" using ($1/99):($2/scale_fac_q_saf) title "0.3" with lines linestyle 10 axes x1y2, \
 "Data/pres_4.0.dat" using ($1/99):($2/scale_fac_pres) title "4.0" with lines linestyle 1 axes x1y1, \
 "Data/pres_2.0.dat" using ($1/99):($2/scale_fac_pres) title "2.0" with lines linestyle 2 axes x1y1, \
 "Data/pres_1.5.dat" using ($1/99):($2/scale_fac_pres) title "1.5" with lines linestyle 3 axes x1y1, \
 "Data/pres_1.0.dat" using ($1/99):($2/scale_fac_pres) title "1.0" with lines linestyle 4 axes x1y1, \
 "Data/pres_0.8.dat" using ($1/99):($2/scale_fac_pres) title "0.8" with lines linestyle 5 axes x1y1, \
 "Data/pres_0.7.dat" using ($1/99):($2/scale_fac_pres) title "0.7" with lines linestyle 6 axes x1y1, \
 "Data/pres_0.6.dat" using ($1/99):($2/scale_fac_pres) title "0.6" with lines linestyle 7 axes x1y1, \
 "Data/pres_0.5.dat" using ($1/99):($2/scale_fac_pres) title "0.5" with lines linestyle 8 axes x1y1, \
 "Data/pres_0.4.dat" using ($1/99):($2/scale_fac_pres) title "0.4" with lines linestyle 9 axes x1y1, \
 "Data/pres_0.3.dat" using ($1/99):($2/scale_fac_pres) title "0.3" with lines linestyle 10 axes x1y1

unset multiplot; set output
