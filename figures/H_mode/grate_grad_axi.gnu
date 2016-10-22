set border 4095 front linetype -1 linewidth 1.5;

set terminal epslatex size 11cm,8cm font 11;
set output 'grate_grad_axi.tex';
#set terminal pdf size 10cm,8
#set output 'grate_grad_axi.pdf';

set style line 1 lc 'blue' lt 1 lw 3.5 pt 7 ps 1.0;
set style line 2 lc 'red' lt 1 lw 3.5 pt 7 ps 1.0;
unset title

set multiplot layout 2,1

set xrange [0:8]
set yrange [0:0.4]
set xtics 0,1,8 nomirror
set xtics format ''
set ytics 0,0.1,0.4 nomirror
set ylabel 'growth rate $\left[ \hphantom{.}\right]$'
unset xlabel

set lmargin at screen 0.15;
set rmargin at screen 0.99;
set bmargin at screen 0.575;
set tmargin at screen 0.99;

set style rectangle back fc "green" fillstyle transparent solid 0.5 noborder
set obj rect from 0, graph 0 to 3.5, graph 1
set grid noxtics noytics noztics front 

set arrow from 3.5,0 to 3.5,80 nohead lc "black" dashtype 2 linewidth 1

unset key

plot \
 'Data/grate_grad_height_axi.dat' using 2:(sqrt(-$3)) title 'height' with linespoints linestyle 1, \
 'Data/grate_grad_width_axi.dat' using 2:(sqrt(-$3)) title 'width' with linespoints linestyle 2, \

set xrange [0:8]
set yrange [0:80]
set xtics 0,1,8 mirror
set xtics format '%.0f'
set ytics 0,20,60 nomirror
set ylabel 'marg. unstable $n \left[ \hphantom{.}\right]$'
set xlabel 'pedestal pressure gradient $\left[\frac{kPa}{cm}\right]$'

set bmargin at screen 0.16;
set tmargin at screen 0.575;

set key at screen 0.45,0.9

plot \
 'Data/grate_grad_height_axi.dat' using 2:4 title 'height' with linespoints linestyle 1, \
 'Data/grate_grad_width_axi.dat' using 2:4 title 'width' with linespoints linestyle 2, \
