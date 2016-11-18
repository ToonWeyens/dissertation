set terminal pdf size 5, 2 font 'cm-super,12'
set output "comp_EN_H_mode.pdf"

#set title "comparison EP (normalized to EK)"

# extra normalization factor for imperfect energy reconstruction
EN_AXI=1.0640430544929986
EN_RIPPLE=0.49161387783877797

# kinetical energy
EK_AXI=1.8840632624006709E+01
EK_RIPPLE=1.2951884895961042E+01

##set multiplot layout 2,1 margins 0.1,0.95,.1,.9 spacing 0,0 title "Comparison EP (normalized to EK)\n" font ",12"
#set key autotitle column nobox samplen 1 noenhanced bottom right
set nokey

set auto x
set auto y
set style data histogram
set style histogram cluster gap 1
set style fill solid border -1
set boxwidth 0.9
set xtic scale 0
set style fill pattern 1 border lt -1
set xzeroaxis

set ylabel "Energy fraction"

##unset xtics
set ytics -0.15,0.05,0.15
set yrange [-0.15:0.15]
plot "Data/comp_EN_H_mode.dat" using ($2/EK_AXI*EN_AXI):xtic(1) ti col fc rgb "blue", \
    #"Data/comp_EN_H_mode.dat" using ($3/EK_RIPPLE*EN_RIPPLE):xtic(1) ti col fc rgb "red"
