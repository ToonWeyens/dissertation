set border 4095 front linetype -1 linewidth 1.5;

set terminal epslatex size 11cm,4cm font 11;
set output 'grate_height_axi.tex';

#set terminal pdf size 11cm,4
#set output 'grate_height_axi.pdf';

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

stats "Data/HMOD_4.0.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_40_'
stats "Data/HMOD_2.0.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_20_'
stats "Data/HMOD_1.5.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_15_'
stats "Data/HMOD_1.0.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_10_'
stats "Data/HMOD_0.8.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_08_'
#stats "Data/HMOD_0.7.dat" using (column(4)<0?sqrt(-column(4)):1/0) nooutput name 'Y_07_'

set label '{\color[RGB]{114,151,230} \footnotesize 4.0}' at 105,1.04*Y_40_max
set label '{\color[RGB]{103,235,132} \footnotesize 2.0}' at 105,0.98*Y_20_max
set label '{\color[RGB]{249,122,109} \footnotesize 1.5}' at 105,0.96*Y_15_max
set label '{\color[RGB]{249,201,109} \footnotesize 1.0}' at 105,Y_10_max
set label '{\color[RGB]{29,69,153} \footnotesize 0.8}' at 105,Y_08_max
#set label '{\color[RGB]{17,173,52} \footnotesize 0.7}' at 105,Y_07_max

set label '{\footnotesize A}' at 16,0.21

set arrow from 100,0 to 100,0.4 nohead lc "black" dashtype 2 linewidth 1

# normalization factors: to translate from COBRA normalization to MISHKA normalization:
#  gNM = gNC*g0C/g0M = gNC*T0M/T0C 
#      with gN: normalized gamma
#           g0: normalization factor for gamma
#           T0: 1/g0
#           M: MISHKA versus C: COBRA
# so that the normalization factor would be T0M/T0C.
# However: as COBRA has an internal normalization that is not compatible with PB3D, PB3D outputs
# an extra factor that has to be multiplied with the PB3D eigenvalues to translate them to COBRA
# eigenvalues. Calling this fac_extra, the normalization factor becomes:
#  norm_fac = T0M/T0C * 1/sqrt(fac_extra) .
# Note that T0M and T0C are found by running PB3D with norm_style = 1 and 2, respectively.
unset title
plot \
 'Data/HMOD_4.0.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '4.0' with linespoints linestyle 1, \
 'Data/HMOD_2.0.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '2.0' with linespoints linestyle 2, \
 'Data/HMOD_1.5.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '1.5' with linespoints linestyle 3, \
 'Data/HMOD_1.0.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '1.0' with linespoints linestyle 4, \
 'Data/HMOD_0.8.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.8' with linespoints linestyle 5, \
 'Data/HMOD_4.0.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) every ::9::9 title '4.0' with circles lc rgb "black", \

 #'Data/HMOD_0.7.dat' using 2:(column(4)<0?sqrt(-column(4)):1/0) title '0.7' with linespoints linestyle 6, \
