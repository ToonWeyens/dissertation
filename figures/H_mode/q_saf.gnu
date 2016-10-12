#set grid
set border 4095 front linetype -1 linewidth 1.5;
#set terminal epslatex size 10cm,8cm font 11;
#set output "q_saf_Hmode.tex"
set terminal pdf size 10cm,8cm;
set output "q_saf_Hmode.pdf"

set nokey
set yzeroaxis
set xlabel "$s \\left[ \\hphantom{.}\\right]$"
set ylabel "$q \\left[ \\hphantom{.}\\right]$"

scale_fac=1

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


set xtics 0,0.2,1 nomirror
set ytics 0,1,5 nomirror
set xrange [-0.1:1]
set yrange [0:5.5]

plot \
 "Data/q_saf_4.0.dat" using ($1/99):($2/scale_fac) title "4.0" with lines linestyle 1, \
 "Data/q_saf_2.0.dat" using ($1/99):($2/scale_fac) title "2.0" with lines linestyle 2, \
 "Data/q_saf_1.5.dat" using ($1/99):($2/scale_fac) title "1.5" with lines linestyle 3, \
 "Data/q_saf_1.0.dat" using ($1/99):($2/scale_fac) title "1.0" with lines linestyle 4, \
 "Data/q_saf_0.8.dat" using ($1/99):($2/scale_fac) title "0.8" with lines linestyle 5, \
 "Data/q_saf_0.7.dat" using ($1/99):($2/scale_fac) title "0.7" with lines linestyle 6, \
 "Data/q_saf_0.6.dat" using ($1/99):($2/scale_fac) title "0.6" with lines linestyle 7, \
 "Data/q_saf_0.5.dat" using ($1/99):($2/scale_fac) title "0.5" with lines linestyle 8, \
 "Data/q_saf_0.4.dat" using ($1/99):($2/scale_fac) title "0.4" with lines linestyle 9, \
 "Data/q_saf_0.3.dat" using ($1/99):($2/scale_fac) title "0.3" with lines linestyle 10
