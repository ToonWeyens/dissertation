from numpy import *
from mayavi.mlab import outline, mesh, axes, view, draw, show, savefig, close
from os import system

def pause():
    programPause = raw_input("Press the <ENTER> key to continue...")

# some variables
q = 3
delta_a = 0.1
# delta_a = 0.01
np = 300
np2 = np/2
N = 2
rbc = array( [9.6720690375701324E-01, 3.4440375002936768E-01, -1.1904757213324754E-02, -4.1772160236011310E-02, 1.3215265130166107E-02, 6.0974191236555682E-03, -5.8308197167435587E-03, 3.2082375788449662E-04, 1.7774670179538745E-03, -8.3618659375091372E-04, -2.8224473748890373E-04, 4.2865619376285431E-04, -8.0936813832560139E-05, -1.2929177402273395E-04, 8.9843802589499120E-05, 1.0768917154736974E-05, -4.1246055508657340E-05, 1.4635774272448968E-05, 1.0251335012675872E-05, -1.0899682532799219E-05, 8.1047453633914031E-07, 4.2404050899070463E-06, -2.3569775540089592E-06, -6.9907067466986238E-07, 1.3534116819009442E-06, -3.4380141183356854E-07, -4.2401286826935094E-07, 3.5642722216957690E-07, 1.6053435462666907E-08, -1.6353039444402635E-07, 7.3543137432019605E-08, 3.7924611199855461E-08, -5.1250538279474913E-08, 7.6954334698083391E-09, 1.8791336341577912E-08, -1.2841986132667590E-08, -2.0749562094342584E-09, 6.5825027956075738E-09, -2.3768429539797437E-09, -2.0281391971000013E-09, 1.8152889118659476E-09])
zbs = array([0.0000000000000000E+00, 4.3675065745371799E-01, -5.3681435271888428E-02, -5.0574747287158370E-02, 2.8561412711752658E-02, 2.7051677130813462E-03, -9.5153279382011527E-03, 3.0714277343909316E-03, 1.9070413501597726E-03, -1.9144172588198836E-03, 1.5267044577915322E-04, 6.4957443404282098E-04, -3.5397842657708731E-04, -9.1626452240176548E-05, 1.8319792733696618E-04, -4.8434080580778884E-05, -5.2107966802822683E-05, 4.4567204940098585E-05, 6.1050918642342795E-07, -1.9031776707693280E-05, 8.8304373946018153E-06, 3.8918657445485489E-06, -5.6628463083127441E-06, 1.0476417428132248E-06, 1.9524115581746154E-06, -1.4029493532076892E-06, -1.7500220854408683E-07, 7.0267901332177729E-07, -2.6508005618883295E-07, -1.8263676491368217E-07, 2.0779037945157868E-07, -1.8607607746430253E-08, -8.2923031437880287E-08, 4.8737433157336996E-08, 1.2694427547972745E-08, -2.8271400615198359E-08, 8.3562584204577732E-09, 9.1766016848932969E-09, -7.8741089386033461E-09, -7.1258261636353155E-10, 3.4319006761951787E-09])

# grid
theta, zeta = mgrid[0:np:1, 0:np:1]
theta = theta*2*pi/(np-1)
zeta = zeta*1.5*pi/(np-1)

# functions
def calc_XYZ(theta,zeta,N,q,delta_a,X,Y,Z):
    R = zeros(shape(theta))
    Z[:,:] = zeros(shape(theta))
    n_mod = size(rbc)
    for m in range(1,n_mod):
        R = R + rbc[m]*cos(m*theta)
        Z[:,:] = Z[:,:] + zbs[m]*sin(m*theta)
    R = R *(1+delta_a*cos(N*(zeta - q*theta))) + rbc[0]
    Z[:,:] = Z[:,:] *(1+delta_a*cos(N*(zeta - q*theta))) + zbs[0]
    X[:,:] = R * cos(zeta)
    Y[:,:] = R * sin(zeta)
    print("Calculated X, Y and Z for")
    print("    delta_a = "+str(delta_a))
    print("    N       = "+str(N))
    print("    q       = "+str(q))
    return


def create_plot_mayavi():
    mesh(X,Y,Z,scalars=D,colormap=colorname2,vmin=amin(D),vmax=amax(D))
    outline()
    mesh(X0[:,np2-1:np-1],Y0[:,np2-1:np-1],Z0[:,np2-1:np-1],scalars=zeros(shape(D[:,np2-1:np-1])),opacity=0.4,colormap="gray")


def view_plot_at_angle_mayavi(angle):
    view(azimuth=angle)
    draw()
    show()


def save_plot_at_angle_mayavi(angle):
    view(azimuth=angle)
    draw()
    figname = "frames/fluted_mode_" +  str(angle).zfill(3) + ".png"
    print("writing output to '"+figname+"'")
    savefig(figname,magnification=4)

# unperturbed flux surface
X0 = zeros(shape(theta))
Y0 = zeros(shape(theta))
Z0 = zeros(shape(theta))
calc_XYZ(theta,zeta,N,q,0,X0,Y0,Z0)

# perturbed flux surface
X = zeros(shape(theta))
Y = zeros(shape(theta))
Z = zeros(shape(theta))
calc_XYZ(theta,zeta,N,q,delta_a,X,Y,Z)

# color according to perturbation strength
# D = sqrt(square(X)+square(Y)+square(Z)) - sqrt(square(X0)+square(Y0)+square(Z0)); colorname = "bwr"; colorname2 = "blue-red"
D = sqrt(square(X-X0)+square(Y-Y0)+square(Z-Z0)); colorname = "PuBuGn"; colorname2 = "Reds"

# create plot
create_plot_mayavi()

## To test
#view_plot_at_angle_mayavi(0)
#pause()

# Creating 360 outputs
# make sure folder frame exists
system('mkdir -p frames')
# save at various angles
for i in range(0,360):
    save_plot_at_angle_mayavi(i)

# close
close(all=True)

# create output movie in shell
system('ffmpeg -y -framerate 30 -i frames/fluted_mode_%3d.png -s:v 1280x720 -c:v libx264 -profile:v high -crf 20 -pix_fmt yuv420p fluted_modes.mp4')
