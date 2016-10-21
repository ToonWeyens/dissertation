set border 4095 front linetype -1 linewidth 1.5;

set terminal epslatex size 11cm,4cm font 11;
set output 'grate_width_axi.tex';

#set terminal pdf size 11cm,4
#set output 'grate_width_axi.pdf';

set lmargin at screen 0.15;
set rmargin at screen 0.99;
set bmargin at screen 0.20;
set tmargin at screen 0.99;
show margin

set style line 1 lc rgb "#7297E6" lt 1 lw 3.5 pt 7 ps 1.0;
set style line 2 lc rgb "#67EB84" lt 1 lw 3.5 pt 7 ps 1.0;
set style line 3 lc rgb "#F97A6D" lt 1 lw 3.5 pt 7 ps 1.0;
set style line 4 lc rgb "#F9C96D" lt 1 lw 3.5 pt 7 ps 1.0;
set style line 5 lc rgb "#1D4599" lt 1 lw 3.5 pt 7 ps 1.0;
set style line 6 lc rgb "#11AD34" lt 1 lw 3.5 pt 7 ps 1.0;
unset key
set ylabel 'growth rate $\left[ \hphantom{.}\right]$'
set xlabel 'mode number n $\left[ \hphantom{.}\right]$'

set xrange [0:110]
set yrange [0:0.4]
set xtics 0,10,100 nomirror
set ytics 0,0.1,0.4 nomirror

stats "Data/HMOD_0.96.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_96_'
stats "Data/HMOD_0.95.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_95_'
stats "Data/HMOD_0.94.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_94_'
#stats "Data/HMOD_0.93.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_93_'
#stats "Data/HMOD_0.92.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_92_'
#stats "Data/HMOD_0.91.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_91_'

set label '{\color[RGB]{114,151,230} \footnotesize 0.14}' at 105,Y_96_max
set label '{\color[RGB]{103,235,132} \footnotesize 0.15}' at 105,Y_95_max
set label '{\color[RGB]{249,122,109} \footnotesize 0.16}' at 105,Y_94_max
#set label '{\color[RGB]{249,201,109} \footnotesize 0.17}' at 105,Y_93_max
#set label '{\color[RGB]{29,69,153} \footnotesize 0.18}' at 105,Y_92_max
#set label '{\color[RGB]{17,173,52} \footnotesize 0.19}' at 105,Y_91_max

set label '{\footnotesize B}' at 17,0.15

set arrow from 100,0 to 100,0.4 nohead lc "black" dashtype 2 linewidth 1
unset title

plot \
 'Data/HMOD_0.96.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.96' with linespoints linestyle 1, \
 'Data/HMOD_0.95.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.95' with linespoints linestyle 2, \
 'Data/HMOD_0.94.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.94' with linespoints linestyle 3, \
 'Data/HMOD_0.96.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) every ::9::9 title '0.96' with circles lc rgb "black", \

 #'Data/HMOD_0.93.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.93' with linespoints linestyle 4, \
 #'Data/HMOD_0.92.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.92' with linespoints linestyle 5, \
 #'Data/HMOD_0.91.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.91' with linespoints linestyle 6, \
