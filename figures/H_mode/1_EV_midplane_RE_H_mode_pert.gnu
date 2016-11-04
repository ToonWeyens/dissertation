# THE DATA IS TAKEN FROM THE SIMULATION CALLED "Hmode_ped0.7_ripple16/0.010_PLOT", which has an extra-high normal resolution.
set terminal epslatex size 11cm,5cm font 7;
set out '1_EV_midplane_RE_H_mode_pert.tex';

#set terminal pdf size 20,15cm;
#set out '1_EV_midplane_RE_H_mode_pert.pdf';

set border 4095 front linetype -1 linewidth 1.5;
set nokey;

stats 'Data/pres_pert.dat' using 2 prefix "pres"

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
set bmargin at screen 0.15;
set tmargin at screen 0.99;
show margin

set xrange [0.7:1.0];
set yrange [0.0:1.1];
set xtics 0.75,0.05,1.0 nomirror
set ytics 0,0.2,1.0 nomirror
set xlabel '$\psi / \psi_\text{edge} \left[ \hphantom{.}\right]$'
set ylabel '$X_m \left[ \hphantom{.}\right]$'

set grid noxtics noytics noztics front 

plot \
 "Data/pres_pert.dat" using ($1):($2/pres_max) ls 10 with filledcurves above y1=0 fs transparent solid 0.35 noborder title 'pressure [pa] (1/1)', \
 "Data/1_EV_midplane_RE_pert.dat" using 1:239 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 2:240 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 3:241 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 4:242 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 5:243 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 6:244 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 7:245 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 8:246 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 9:247 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 10:248 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 11:249 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 12:250 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 13:251 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 14:252 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 15:253 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 16:254 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 17:255 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 18:256 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 19:257 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 20:258 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 21:259 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 22:260 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 23:261 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 24:262 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 25:263 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 26:264 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 27:265 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 28:266 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 29:267 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 30:268 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 31:269 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 32:270 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 33:271 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 34:272 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 35:273 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 36:274 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 37:275 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 38:276 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 39:277 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 40:278 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 41:279 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 42:280 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 43:281 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 44:282 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 45:283 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 46:284 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 47:285 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 48:286 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 49:287 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 50:288 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 51:289 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 52:290 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 53:291 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 54:292 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 55:293 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 56:294 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 57:295 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 58:296 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 59:297 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 60:298 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 61:299 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 62:300 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 63:301 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 64:302 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 65:303 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 66:304 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 67:305 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 68:306 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 69:307 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 70:308 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 71:309 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 72:310 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 73:311 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 74:312 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 75:313 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 76:314 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 77:315 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 78:316 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 79:317 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 80:318 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 81:319 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 82:320 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 83:321 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 84:322 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 85:323 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 86:324 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 87:325 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 88:326 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 89:327 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 90:328 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 91:329 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 92:330 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 93:331 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 94:332 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 95:333 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 96:334 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 97:335 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 98:336 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 99:337 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 100:338 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 101:339 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 102:340 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 103:341 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 104:342 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 105:343 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 106:344 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 107:345 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 108:346 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 109:347 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 110:348 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 111:349 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 112:350 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 113:351 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 114:352 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 115:353 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 116:354 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 117:355 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 118:356 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 119:357 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 120:358 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 121:359 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 122:360 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 123:361 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 124:362 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 125:363 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 126:364 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 127:365 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 128:366 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 129:367 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 130:368 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 131:369 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 132:370 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 133:371 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 134:372 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 135:373 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 136:374 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 137:375 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 138:376 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 139:377 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 140:378 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 141:379 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 142:380 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 143:381 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 144:382 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 145:383 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 146:384 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 147:385 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 148:386 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 149:387 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 150:388 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 151:389 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 152:390 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 153:391 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 154:392 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 155:393 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 156:394 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 157:395 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 158:396 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 159:397 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 160:398 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 161:399 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 162:400 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 163:401 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 164:402 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 165:403 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 166:404 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 167:405 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 168:406 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 169:407 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 170:408 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 171:409 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 172:410 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 173:411 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 174:412 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 175:413 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 176:414 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 177:415 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 178:416 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 179:417 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 180:418 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 181:419 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 182:420 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 183:421 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 184:422 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 185:423 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 186:424 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 187:425 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 188:426 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 189:427 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 190:428 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 191:429 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 192:430 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 193:431 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 194:432 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 195:433 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 196:434 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 197:435 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 198:436 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 199:437 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 200:438 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 201:439 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 202:440 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 203:441 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 204:442 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 205:443 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 206:444 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 207:445 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 208:446 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 209:447 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 210:448 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 211:449 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 212:450 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 213:451 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 214:452 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 215:453 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 216:454 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 217:455 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 218:456 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 219:457 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 220:458 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 221:459 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 222:460 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 223:461 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 224:462 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 225:463 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 226:464 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 227:465 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 228:466 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 229:467 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 230:468 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 231:469 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 232:470 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 233:471 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 234:472 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 235:473 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 236:474 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 237:475 title "EV - midplane" with lines, \
 "Data/1_EV_midplane_RE_pert.dat" using 238:476 title "EV - midplane" with lines
