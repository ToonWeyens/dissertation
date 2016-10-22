#set grid
set border 4095 front linetype -1 linewidth 1.5
set terminal epslatex size 5cm,7.5cm font 11;
set output "cross_section_Hmode.tex"
#set terminal pdf size 5cm,7.5cm;
#set output "cross_section_Hmode.pdf"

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

set xlabel '$R/R_0 \left[ \hphantom{.}\right]$'
set ylabel '$Z/Z_0 \left[ \hphantom{.}\right]$'

plot \
 "Data/cross_section.dat" using (R_0*$1):(R_0*$102) with lines linestyle 1, \
 "Data/cross_section.dat" using (R_0*$11):(R_0*$112) with lines linestyle 2, \
 "Data/cross_section.dat" using (R_0*$21):(R_0*$122) with lines linestyle 3, \
 "Data/cross_section.dat" using (R_0*$31):(R_0*$132) with lines linestyle 4, \
 "Data/cross_section.dat" using (R_0*$41):(R_0*$142) with lines linestyle 5, \
 "Data/cross_section.dat" using (R_0*$51):(R_0*$152) with lines linestyle 6, \
 "Data/cross_section.dat" using (R_0*$61):(R_0*$162) with lines linestyle 7, \
 "Data/cross_section.dat" using (R_0*$71):(R_0*$172) with lines linestyle 8, \
 "Data/cross_section.dat" using (R_0*$81):(R_0*$182) with lines linestyle 9, \
 "Data/cross_section.dat" using (R_0*$91):(R_0*$192) with lines linestyle 10, \
 "Data/cross_section.dat" using (R_0*$101):(R_0*$202) with lines linestyle 11, \
 "Data/cross_section.dat" using (R_0*$11):(-R_0*$112) with lines linestyle 2, \
 "Data/cross_section.dat" using (R_0*$21):(-R_0*$122) with lines linestyle 3, \
 "Data/cross_section.dat" using (R_0*$31):(-R_0*$132) with lines linestyle 4, \
 "Data/cross_section.dat" using (R_0*$41):(-R_0*$142) with lines linestyle 5, \
 "Data/cross_section.dat" using (R_0*$51):(-R_0*$152) with lines linestyle 6, \
 "Data/cross_section.dat" using (R_0*$61):(-R_0*$162) with lines linestyle 7, \
 "Data/cross_section.dat" using (R_0*$71):(-R_0*$172) with lines linestyle 8, \
 "Data/cross_section.dat" using (R_0*$81):(-R_0*$182) with lines linestyle 9, \
 "Data/cross_section.dat" using (R_0*$91):(-R_0*$192) with lines linestyle 10, \
 "Data/cross_section.dat" using (R_0*$101):(-R_0*$202) with lines linestyle 11, \
 "Data/cross_section_inv.dat" using (R_0*$1):(R_0*$254) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$15):(R_0*$268) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$29):(R_0*$282) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$43):(R_0*$296) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$57):(R_0*$310) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$71):(R_0*$324) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$85):(R_0*$338) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$99):(R_0*$352) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$113):(R_0*$366) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$127):(R_0*$380) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$141):(R_0*$394) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$155):(R_0*$408) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$169):(R_0*$422) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$183):(R_0*$436) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$197):(R_0*$450) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$211):(R_0*$464) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$225):(R_0*$478) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$239):(R_0*$492) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$253):(R_0*$506) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$1):(-R_0*$254) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$15):(-R_0*$268) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$29):(-R_0*$282) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$43):(-R_0*$296) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$57):(-R_0*$310) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$71):(-R_0*$324) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$85):(-R_0*$338) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$99):(-R_0*$352) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$113):(-R_0*$366) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$127):(-R_0*$380) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$141):(-R_0*$394) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$155):(-R_0*$408) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$169):(-R_0*$422) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$183):(-R_0*$436) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$197):(-R_0*$450) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$211):(-R_0*$464) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$225):(-R_0*$478) with lines linestyle 13 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$239):(-R_0*$492) with lines linestyle 17 lw 2.5 dashtype 3, \
 "Data/cross_section_inv.dat" using (R_0*$253):(-R_0*$506) with lines linestyle 13 lw 2.5 dashtype 3
