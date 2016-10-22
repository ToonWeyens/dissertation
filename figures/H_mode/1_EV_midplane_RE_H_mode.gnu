set terminal epslatex size 11cm,9cm font 7;
set out '1_EV_midplane_RE_H_mode.tex';
set border 4095 front linetype -1 linewidth 1.5;
set nokey;

stats 'Data/pres_A.dat' using 2 prefix "A"
stats 'Data/pres_B.dat' using 2 prefix "B"

set style line 1 lc rgb "#7297E6" lt 1 lw 1 pt 7 ps 0.5;
set style line 2 lc rgb "#67EB84" lt 1 lw 1 pt 7 ps 0.5;
set style line 3 lc rgb "#F97A6D" lt 1 lw 1 pt 7 ps 0.5;
set style line 4 lc rgb "#F9C96D" lt 1 lw 1 pt 7 ps 0.5;
set style line 5 lc rgb "#1D4599" lt 1 lw 1 pt 7 ps 0.5;
set style line 6 lc rgb "#11AD34" lt 1 lw 1 pt 7 ps 0.5;
set style line 7 lc rgb "#E62B17" lt 1 lw 1 pt 7 ps 0.5;
set style line 8 lc rgb "#E69F17" lt 1 lw 1 pt 7 ps 0.5;
set style line 9 lc rgb "#2F3F60" lt 1 lw 1 pt 7 ps 0.5;
set style line 10 lc rgb "#2F6C3D" lt 1 lw 1 pt 7 ps 0.5;
set style line 11 lc rgb "#8F463F" lt 1 lw 1 pt 7 ps 0.5;
set style line 12 lc rgb "#8F743F" lt 1 lw 1 pt 7 ps 0.5;
set style line 13 lc rgb "#031A49" lt 1 lw 1 pt 7 ps 0.5;
set style line 14 lc rgb "#025214" lt 1 lw 1 pt 7 ps 0.5;
set style line 15 lc rgb "#6D0D03" lt 1 lw 1 pt 7 ps 0.5;
set style line 16 lc rgb "#6D4903" lt 1 lw 1 pt 7 ps 0.5;
set style line 17 lc rgb "#A9BDE6" lt 1 lw 1 pt 7 ps 0.5;
set style line 18 lc rgb "#A6EBB5" lt 1 lw 1 pt 7 ps 0.5;
set style line 19 lc rgb "#F9B7B0" lt 1 lw 1 pt 7 ps 0.5;
set style line 20 lc rgb "#F9E0B0" lt 1 lw 1 pt 7 ps 0.5;
set style line 21 lc rgb "blue" lt 1 lw 1.5 pt 7 ps 0.5;

set multiplot layout 2,1

set lmargin at screen 0.10;
set rmargin at screen 0.99;
set bmargin at screen 0.575;
set tmargin at screen 0.99;
show margin

set xrange [0.7:1.0];
set yrange [0.0:1.1];
set xtics 0.75,0.05,1.0 nomirror
set xtics format ''
set ytics 0,0.2,1.0 nomirror
set ylabel '$X_m \left[ \hphantom{.}\right]$'
unset xlabel

set grid noxtics noytics noztics front 

plot \
 "Data/pres_A.dat" using ($1):($2/A_max) ls 10 with filledcurves above y1=0 fs transparent solid 0.35 noborder title 'pressure [pa] (1/1)', \
 "Data/1_EV_midplane_RE_A.dat" using 1:98 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 2:99 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 3:100 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 4:101 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 5:102 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 6:103 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 7:104 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 8:105 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 9:106 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 10:107 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 11:108 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 12:109 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 13:110 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 14:111 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 15:112 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 16:113 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 17:114 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 18:115 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 19:116 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 20:117 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 21:118 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 22:119 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 23:120 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 24:121 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 25:122 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 26:123 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 27:124 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 28:125 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 29:126 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 30:127 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 31:128 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 32:129 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 33:130 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 34:131 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 35:132 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 36:133 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 37:134 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 38:135 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 39:136 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 40:137 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 41:138 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 42:139 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 43:140 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 44:141 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 45:142 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 46:143 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 47:144 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 48:145 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 49:146 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 50:147 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 51:148 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 52:149 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 53:150 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 54:151 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 55:152 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 56:153 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 57:154 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 58:155 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 59:156 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 60:157 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 61:158 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 62:159 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 63:160 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 64:161 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 65:162 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 66:163 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 67:164 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 68:165 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 69:166 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 70:167 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 71:168 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 72:169 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 73:170 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 74:171 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 75:172 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 76:173 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 77:174 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 78:175 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 79:176 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 80:177 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 81:178 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 82:179 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 83:180 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 84:181 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 85:182 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 86:183 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 87:184 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 88:185 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 89:186 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 90:187 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 91:188 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 92:189 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 93:190 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 94:191 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 95:192 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 96:193 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_A.dat" using 97:194 title "EV - midplane" with lines

set xtics 0.75,0.05,1.0 mirror
set xtics format '%.2f'
set ytics 0,0.2,1.0 nomirror
set ylabel '$X_m \left[ \hphantom{.}\right]$'
set xlabel '$\psi / \psi_\text{edge} \left[ \hphantom{.}\right]$'

set bmargin at screen 0.16;
set tmargin at screen 0.575;

set grid noxtics noytics noztics front 

plot \
 "Data/pres_B.dat" using 1:($2/B_max) ls 10 with filledcurves above y1=0 fs transparent solid 0.35 noborder title 'pressure [pa] (1/1)', \
 "Data/1_EV_midplane_RE_B.dat" using 1:104 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 2:105 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 3:106 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 4:107 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 5:108 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 6:109 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 7:110 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 8:111 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 9:112 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 10:113 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 11:114 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 12:115 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 13:116 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 14:117 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 15:118 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 16:119 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 17:120 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 18:121 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 19:122 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 20:123 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 21:124 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 22:125 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 23:126 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 24:127 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 25:128 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 26:129 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 27:130 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 28:131 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 29:132 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 30:133 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 31:134 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 32:135 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 33:136 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 34:137 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 35:138 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 36:139 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 37:140 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 38:141 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 39:142 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 40:143 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 41:144 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 42:145 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 43:146 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 44:147 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 45:148 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 46:149 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 47:150 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 48:151 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 49:152 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 50:153 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 51:154 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 52:155 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 53:156 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 54:157 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 55:158 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 56:159 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 57:160 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 58:161 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 59:162 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 60:163 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 61:164 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 62:165 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 63:166 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 64:167 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 65:168 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 66:169 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 67:170 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 68:171 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 69:172 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 70:173 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 71:174 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 72:175 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 73:176 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 74:177 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 75:178 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 76:179 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 77:180 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 78:181 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 79:182 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 80:183 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 81:184 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 82:185 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 83:186 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 84:187 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 85:188 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 86:189 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 87:190 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 88:191 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 89:192 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 90:193 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 91:194 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 92:195 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 93:196 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 94:197 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 95:198 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 96:199 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 97:200 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 98:201 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 99:202 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 100:203 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 101:204 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 102:205 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_B.dat" using 103:206 title "EV - midplane" with lines
