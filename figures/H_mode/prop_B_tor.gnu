set border 4095 front linetype -1 linewidth 1.0

set terminal epslatex size 11cm,6cm font 11;
set output 'prop_B_tor.tex';

#set terminal pdf size 11,6
#set output "prop_B_tor.pdf"

set nokey;
set style line 1 lc rgb "#0000FF" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 2 lc rgb "#001CE2" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 3 lc rgb "#0038C6" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 4 lc rgb "#0055AA" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 5 lc rgb "#00718D" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 6 lc rgb "#008D71" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 7 lc rgb "#00AA55" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 8 lc rgb "#00C638" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 9 lc rgb "#00E21C" lt 1 lw 3.5 pt 7 ps 0.5;
set style line 10 lc rgb "#00FF00" lt 1 lw 3.5 pt 7 ps 0.5;

stats 'Data/prop_B_tor.dat' using 92 prefix "A"

set xrange [-pi:pi]
set yrange [0:A_max]
set xtics -3,1,3 nomirror
set ytics 0,10,70 nomirror
set xlabel '$\theta \left[ \text{rad} \right]$'
set ylabel 'proportionality factor $\left[ \frac{1}{m} \right]$'

set lmargin at screen 0.15;
set rmargin at screen 0.99;
set bmargin at screen 0.20;
set tmargin at screen 0.99;
show margin

min_row = 0

set grid noxtics noytics noztics front 
set xzeroaxis

set label '{\color[RGB]{0,0,255} \footnotesize 0.90}' at 2.9,4 front
set label '{\color[RGB]{0,255,0} \footnotesize 1.00}' at 2.9,42 front

set grid noxtics noytics noztics front 

plot \
 A_max*((1+cos(x))/2)**3 with filledcurves above y1=0 fs transparent solid 0.35 noborder title 'pressure [pa] (1/1)', \
 "Data/prop_B_tor.dat" using 1:47 every ::min_row with lines linestyle 1, \
 "Data/prop_B_tor.dat" using 6:52 every ::min_row with lines linestyle 2, \
 "Data/prop_B_tor.dat" using 11:57 every ::min_row with lines linestyle 3, \
 "Data/prop_B_tor.dat" using 16:62 every ::min_row with lines linestyle 4, \
 "Data/prop_B_tor.dat" using 21:67 every ::min_row with lines linestyle 5, \
 "Data/prop_B_tor.dat" using 26:72 every ::min_row with lines linestyle 6, \
 "Data/prop_B_tor.dat" using 31:77 every ::min_row with lines linestyle 7, \
 "Data/prop_B_tor.dat" using 36:82 every ::min_row with lines linestyle 8, \
 "Data/prop_B_tor.dat" using 41:87 every ::min_row with lines linestyle 9, \
 "Data/prop_B_tor.dat" using 46:92 every ::min_row with lines linestyle 10, \
 "Data/prop_B_tor.dat" using (-$1):47 every ::min_row with lines linestyle 1, \
 "Data/prop_B_tor.dat" using (-$6):52 every ::min_row with lines linestyle 2, \
 "Data/prop_B_tor.dat" using (-$11):57 every ::min_row with lines linestyle 3, \
 "Data/prop_B_tor.dat" using (-$16):62 every ::min_row with lines linestyle 4, \
 "Data/prop_B_tor.dat" using (-$21):67 every ::min_row with lines linestyle 5, \
 "Data/prop_B_tor.dat" using (-$26):72 every ::min_row with lines linestyle 6, \
 "Data/prop_B_tor.dat" using (-$31):77 every ::min_row with lines linestyle 7, \
 "Data/prop_B_tor.dat" using (-$36):82 every ::min_row with lines linestyle 8, \
 "Data/prop_B_tor.dat" using (-$41):87 every ::min_row with lines linestyle 9, \
 "Data/prop_B_tor.dat" using (-$46):92 every ::min_row with lines linestyle 10
