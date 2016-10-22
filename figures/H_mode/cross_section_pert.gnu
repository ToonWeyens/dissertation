#set grid
set border 4095 front linetype -1 linewidth 1.5
set terminal epslatex size 5cm,7.5cm font 11;
set output "cross_section_pert_Hmode.tex"
#set terminal pdf size 5cm,7.5cm;
#set output "cross_section_pert_Hmode.pdf"

R_0 = 2.96

set lmargin at screen 0.1;
set rmargin at screen 0.99;
set bmargin at screen 0.15;
set tmargin at screen 0.99;
show margin

set xrange [1.8:4]
set yrange [-1.8:1.8]
set xtics 1.5,0.5,4.5 nomirror
set ytics -2,0.5,2 nomirror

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

set xlabel '$R/R_0 \left[ \hphantom{.}\right]$'
set ylabel '$Z/Z_0 \left[ \hphantom{.}\right]$'

plot \
 "Data/cross_section_pert_inv.dat" using (R_0*$1):(R_0*$38) with lines linestyle 1, \
 "Data/cross_section_pert_inv.dat" using (R_0*$2):(R_0*$39) with lines linestyle 2, \
 "Data/cross_section_pert_inv.dat" using (R_0*$3):(R_0*$40) with lines linestyle 3, \
 "Data/cross_section_pert_inv.dat" using (R_0*$4):(R_0*$41) with lines linestyle 4, \
 "Data/cross_section_pert_inv.dat" using (R_0*$5):(R_0*$42) with lines linestyle 5, \
 "Data/cross_section_pert_inv.dat" using (R_0*$6):(R_0*$43) with lines linestyle 6, \
 "Data/cross_section_pert_inv.dat" using (R_0*$7):(R_0*$44) with lines linestyle 7, \
 "Data/cross_section_pert_inv.dat" using (R_0*$8):(R_0*$45) with lines linestyle 8, \
 "Data/cross_section_pert_inv.dat" using (R_0*$9):(R_0*$46) with lines linestyle 9, \
 "Data/cross_section_pert_inv.dat" using (R_0*$10):(R_0*$47) with lines linestyle 10, \
 "Data/cross_section_pert_inv.dat" using (R_0*$11):(R_0*$48) with lines linestyle 11, \
 "Data/cross_section_pert_inv.dat" using (R_0*$12):(R_0*$49) with lines linestyle 12, \
 "Data/cross_section_pert_inv.dat" using (R_0*$13):(R_0*$50) with lines linestyle 13, \
 "Data/cross_section_pert_inv.dat" using (R_0*$14):(R_0*$51) with lines linestyle 14, \
 "Data/cross_section_pert_inv.dat" using (R_0*$15):(R_0*$52) with lines linestyle 15, \
 "Data/cross_section_pert_inv.dat" using (R_0*$16):(R_0*$53) with lines linestyle 16, \
 "Data/cross_section_pert_inv.dat" using (R_0*$17):(R_0*$54) with lines linestyle 17, \
 "Data/cross_section_pert_inv.dat" using (R_0*$18):(R_0*$55) with lines linestyle 18, \
 "Data/cross_section_pert_inv.dat" using (R_0*$19):(R_0*$56) with lines linestyle 19, \
 "Data/cross_section_pert_inv.dat" using (R_0*$20):(R_0*$57) with lines linestyle 20, \
 "Data/cross_section_pert_inv.dat" using (R_0*$21):(R_0*$58) with lines linestyle 1, \
 "Data/cross_section_pert_inv.dat" using (R_0*$22):(R_0*$59) with lines linestyle 2, \
 "Data/cross_section_pert_inv.dat" using (R_0*$23):(R_0*$60) with lines linestyle 3, \
 "Data/cross_section_pert_inv.dat" using (R_0*$24):(R_0*$61) with lines linestyle 4, \
 "Data/cross_section_pert_inv.dat" using (R_0*$25):(R_0*$62) with lines linestyle 5, \
 "Data/cross_section_pert_inv.dat" using (R_0*$26):(R_0*$63) with lines linestyle 6, \
 "Data/cross_section_pert_inv.dat" using (R_0*$27):(R_0*$64) with lines linestyle 7, \
 "Data/cross_section_pert_inv.dat" using (R_0*$28):(R_0*$65) with lines linestyle 8, \
 "Data/cross_section_pert_inv.dat" using (R_0*$29):(R_0*$66) with lines linestyle 9, \
 "Data/cross_section_pert_inv.dat" using (R_0*$30):(R_0*$67) with lines linestyle 10, \
 "Data/cross_section_pert_inv.dat" using (R_0*$31):(R_0*$68) with lines linestyle 11, \
 "Data/cross_section_pert_inv.dat" using (R_0*$32):(R_0*$69) with lines linestyle 12, \
 "Data/cross_section_pert_inv.dat" using (R_0*$33):(R_0*$70) with lines linestyle 13, \
 "Data/cross_section_pert_inv.dat" using (R_0*$34):(R_0*$71) with lines linestyle 14, \
 "Data/cross_section_pert_inv.dat" using (R_0*$35):(R_0*$72) with lines linestyle 15, \
 "Data/cross_section_pert_inv.dat" using (R_0*$36):(R_0*$73) with lines linestyle 16, \
 "Data/cross_section_pert_inv.dat" using (R_0*$37):(R_0*$74) with lines linestyle 17, \
 "Data/cross_section_pert.dat" using (R_0*$1):(R_0*$3) with lines linestyle 11 dashtype 2 lw 2.5, \
 "Data/cross_section_pert.dat" using (R_0*$2):(R_0*$4) with lines linestyle 11 dashtype 2 lw 2.5, \
 "Data/cross_section.dat" using (R_0*$101):(R_0*$202) with lines linestyle 11 dashtype 1 lw 3.5, \
 "Data/cross_section.dat" using (R_0*$101):(-R_0*$202) with lines linestyle 11 dashtype 1 lw 3.5, \
 "Data/cross_section.dat" using (R_0*$1):(R_0*$102) with points linestyle 11 lw 3.5
