#set grid
set border 4095 front linetype -1 linewidth 1.5
set terminal epslatex size 5cm,7.5cm font 11;
set output "cross_section_pert_Hmode.tex"
#set terminal pdf size 5cm,7.5cm;
#set output "cross_section_pert_Hmode.pdf"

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
set style line 1 lc rgb "#7297E6" lt 1 lw 1.5 pt 7 ps 0.2;
set style line 2 lc rgb "#67EB84" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 3 lc rgb "#F97A6D" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 4 lc rgb "#F9C96D" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 5 lc rgb "#1D4599" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 6 lc rgb "#11AD34" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 7 lc rgb "#E62B17" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 8 lc rgb "#E69F17" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 9 lc rgb "#2F3F60" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 10 lc rgb "#2F6C3D" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 11 lc rgb "#8F463F" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 12 lc rgb "#8F743F" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 13 lc rgb "#031A49" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 14 lc rgb "#025214" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 15 lc rgb "#6D0D03" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 16 lc rgb "#6D4903" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 17 lc rgb "#A9BDE6" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 18 lc rgb "#A6EBB5" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 19 lc rgb "#F9B7B0" lt 1 lw 1.5 pt 7 ps 0.5;
set style line 20 lc rgb "#F9E0B0" lt 1 lw 1.5 pt 7 ps 0.5;

set xlabel "$R/R_0 \\left[\\hphantom{.} \\right]$"
set ylabel "$Z/Z_0 \\left[\\hphantom{.} \\right]$"

plot \
 "Data/cross_section_pert_inv.dat" using 1:38 with lines linestyle 1, \
 "Data/cross_section_pert_inv.dat" using 2:39 with lines linestyle 2, \
 "Data/cross_section_pert_inv.dat" using 3:40 with lines linestyle 3, \
 "Data/cross_section_pert_inv.dat" using 4:41 with lines linestyle 4, \
 "Data/cross_section_pert_inv.dat" using 5:42 with lines linestyle 5, \
 "Data/cross_section_pert_inv.dat" using 6:43 with lines linestyle 6, \
 "Data/cross_section_pert_inv.dat" using 7:44 with lines linestyle 7, \
 "Data/cross_section_pert_inv.dat" using 8:45 with lines linestyle 8, \
 "Data/cross_section_pert_inv.dat" using 9:46 with lines linestyle 9, \
 "Data/cross_section_pert_inv.dat" using 10:47 with lines linestyle 10, \
 "Data/cross_section_pert_inv.dat" using 11:48 with lines linestyle 11, \
 "Data/cross_section_pert_inv.dat" using 12:49 with lines linestyle 12, \
 "Data/cross_section_pert_inv.dat" using 13:50 with lines linestyle 13, \
 "Data/cross_section_pert_inv.dat" using 14:51 with lines linestyle 14, \
 "Data/cross_section_pert_inv.dat" using 15:52 with lines linestyle 15, \
 "Data/cross_section_pert_inv.dat" using 16:53 with lines linestyle 16, \
 "Data/cross_section_pert_inv.dat" using 17:54 with lines linestyle 17, \
 "Data/cross_section_pert_inv.dat" using 18:55 with lines linestyle 18, \
 "Data/cross_section_pert_inv.dat" using 19:56 with lines linestyle 19, \
 "Data/cross_section_pert_inv.dat" using 20:57 with lines linestyle 20, \
 "Data/cross_section_pert_inv.dat" using 21:58 with lines linestyle 1, \
 "Data/cross_section_pert_inv.dat" using 22:59 with lines linestyle 2, \
 "Data/cross_section_pert_inv.dat" using 23:60 with lines linestyle 3, \
 "Data/cross_section_pert_inv.dat" using 24:61 with lines linestyle 4, \
 "Data/cross_section_pert_inv.dat" using 25:62 with lines linestyle 5, \
 "Data/cross_section_pert_inv.dat" using 26:63 with lines linestyle 6, \
 "Data/cross_section_pert_inv.dat" using 27:64 with lines linestyle 7, \
 "Data/cross_section_pert_inv.dat" using 28:65 with lines linestyle 8, \
 "Data/cross_section_pert_inv.dat" using 29:66 with lines linestyle 9, \
 "Data/cross_section_pert_inv.dat" using 30:67 with lines linestyle 10, \
 "Data/cross_section_pert_inv.dat" using 31:68 with lines linestyle 11, \
 "Data/cross_section_pert_inv.dat" using 32:69 with lines linestyle 12, \
 "Data/cross_section_pert_inv.dat" using 33:70 with lines linestyle 13, \
 "Data/cross_section_pert_inv.dat" using 34:71 with lines linestyle 14, \
 "Data/cross_section_pert_inv.dat" using 35:72 with lines linestyle 15, \
 "Data/cross_section_pert_inv.dat" using 36:73 with lines linestyle 16, \
 "Data/cross_section_pert_inv.dat" using 37:74 with lines linestyle 17, \
 "Data/cross_section_pert.dat" using 1:3 with lines linestyle 11 dashtype 2 lw 2.5, \
 "Data/cross_section_pert.dat" using 2:4 with lines linestyle 11 dashtype 2 lw 2.5, \
 "Data/cross_section.dat" using 101:202 with lines linestyle 11 dashtype 1 lw 3.5, \
 "Data/cross_section.dat" using 101:(-$202) with lines linestyle 11 dashtype 1 lw 3.5, \
 "Data/cross_section.dat" using 1:102 with points linestyle 11 lw 3.5
