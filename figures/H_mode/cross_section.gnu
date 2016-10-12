#set grid
set border 4095 front linetype -1 linewidth 1.5
set terminal epslatex size 8cm,8cm font 11;
set output "cross_section_Hmode.tex"
#set terminal pdf size 10cm,8cm;
#set output "cross_section_Hmode.pdf"

set lmargin at screen 0.1;
set rmargin at screen 0.99;
set bmargin at screen 0.1;
set tmargin at screen 0.99;
show margin

set nokey;
set size ratio 1
set style line 1 lc rgb "#7297E6" lt 1 lw 3.5 pt 7 ps 0.2;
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

set xlabel "$R/R_0 \\left[\\hphantom{.} \\right]$"
set ylabel "$Z/Z_0 \\left[\\hphantom{.} \\right]$"

plot \
 "Data/cross_section.dat" using 1:100 with linespoints linestyle 1, \
 "Data/cross_section.dat" using 10:109 with lines linestyle 10, \
 "Data/cross_section.dat" using 19:118 with lines linestyle 19, \
 "Data/cross_section.dat" using 28:127 with lines linestyle 8, \
 "Data/cross_section.dat" using 37:136 with lines linestyle 17, \
 "Data/cross_section.dat" using 46:145 with lines linestyle 6, \
 "Data/cross_section.dat" using 55:154 with lines linestyle 15, \
 "Data/cross_section.dat" using 64:163 with lines linestyle 4, \
 "Data/cross_section.dat" using 73:172 with lines linestyle 13, \
 "Data/cross_section.dat" using 82:181 with lines linestyle 2, \
 "Data/cross_section.dat" using 91:190 with lines linestyle 11, \
 "Data/cross_section.dat" using 99:198 with lines linestyle 19, \
 "Data/cross_section.dat" using 99:198 with lines linestyle 19, \
 "Data/cross_section.dat" using 10:(-$109) with lines linestyle 10, \
 "Data/cross_section.dat" using 19:(-$118) with lines linestyle 19, \
 "Data/cross_section.dat" using 28:(-$127) with lines linestyle 8, \
 "Data/cross_section.dat" using 37:(-$136) with lines linestyle 17, \
 "Data/cross_section.dat" using 46:(-$145) with lines linestyle 6, \
 "Data/cross_section.dat" using 55:(-$154) with lines linestyle 15, \
 "Data/cross_section.dat" using 64:(-$163) with lines linestyle 4, \
 "Data/cross_section.dat" using 73:(-$172) with lines linestyle 13, \
 "Data/cross_section.dat" using 82:(-$181) with lines linestyle 2, \
 "Data/cross_section.dat" using 91:(-$190) with lines linestyle 11, \
 "Data/cross_section.dat" using 99:(-$198) with lines linestyle 19

