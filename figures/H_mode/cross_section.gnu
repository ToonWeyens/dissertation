#set grid
set border 4095 front linetype -1 linewidth 1.5
set terminal epslatex size 5cm,7.5cm font 11;
set output "cross_section_Hmode.tex"
#set terminal pdf size 5cm,7.5cm;
#set output "cross_section_Hmode.pdf"

set lmargin at screen 0.1;
set rmargin at screen 0.99;
set bmargin at screen 0.15;
set tmargin at screen 0.99;
show margin

set xrange [0.6:1.4]
set yrange [-0.6:0.6]
set xtics 0.6,0.2,1.4 nomirror
set ytics -0.6,0.2,0.6 nomirror

set nokey;
set size ratio -1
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
 "Data/cross_section.dat" using 1:102 with lines linestyle 1, \
 "Data/cross_section.dat" using 11:112 with lines linestyle 2, \
 "Data/cross_section.dat" using 21:122 with lines linestyle 3, \
 "Data/cross_section.dat" using 31:132 with lines linestyle 4, \
 "Data/cross_section.dat" using 41:142 with lines linestyle 5, \
 "Data/cross_section.dat" using 51:152 with lines linestyle 6, \
 "Data/cross_section.dat" using 61:162 with lines linestyle 7, \
 "Data/cross_section.dat" using 71:172 with lines linestyle 8, \
 "Data/cross_section.dat" using 81:182 with lines linestyle 9, \
 "Data/cross_section.dat" using 91:192 with lines linestyle 10, \
 "Data/cross_section.dat" using 101:202 with lines linestyle 11, \
 "Data/cross_section.dat" using 11:(-$112) with lines linestyle 2, \
 "Data/cross_section.dat" using 21:(-$122) with lines linestyle 3, \
 "Data/cross_section.dat" using 31:(-$132) with lines linestyle 4, \
 "Data/cross_section.dat" using 41:(-$142) with lines linestyle 5, \
 "Data/cross_section.dat" using 51:(-$152) with lines linestyle 6, \
 "Data/cross_section.dat" using 61:(-$162) with lines linestyle 7, \
 "Data/cross_section.dat" using 71:(-$172) with lines linestyle 8, \
 "Data/cross_section.dat" using 81:(-$182) with lines linestyle 9, \
 "Data/cross_section.dat" using 91:(-$192) with lines linestyle 10, \
 "Data/cross_section.dat" using 101:(-$202) with lines linestyle 11, \
 "Data/cross_section_inv.dat" using 1:254 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 15:268 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 29:282 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 43:296 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 57:310 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 71:324 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 85:338 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 99:352 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 113:366 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 127:380 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 141:394 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 155:408 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 169:422 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 183:436 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 197:450 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 211:464 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 225:478 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 239:492 with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 253:506 with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 1:(-$254) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 15:(-$268) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 29:(-$282) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 43:(-$296) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 57:(-$310) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 71:(-$324) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 85:(-$338) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 99:(-$352) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 113:(-$366) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 127:(-$380) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 141:(-$394) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 155:(-$408) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 169:(-$422) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 183:(-$436) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 197:(-$450) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 211:(-$464) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 225:(-$478) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 239:(-$492) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using 253:(-$506) with lines linestyle 13 lw 2.5 dashtype 3
