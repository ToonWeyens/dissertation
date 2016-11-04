set border 4095 front linetype -1 linewidth 1.0

set terminal epslatex size 11cm,5cm font 11;
set output 'pres_vs_ripple.tex';

#set terminal pdf size 11,5
#set output "pres_vs_ripple.pdf"

set nokey;
set style line 1 lc rgb "#0000FF" lt 1 lw 3.5 pt 7 ps 1.5;

set xrange [0:3.0]
set yrange [10:20]
set xtics 0,0.5,3.0 nomirror
set ytics 10,2,20 nomirror
set xlabel '$\delta r \left[ cm \right]$'
set ylabel 'pedestal pressure $\left[ \text{kPa} \right]$'

set lmargin at screen 0.15;
set rmargin at screen 0.99;
set bmargin at screen 0.20;
set tmargin at screen 0.99;
show margin

set grid noxtics noytics noztics front 
set xzeroaxis

set grid noxtics noytics noztics front 

plot \
 "Data/pres_vs_ripple.dat" using 1:2 with linespoints linestyle 1, \
