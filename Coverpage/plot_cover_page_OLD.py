# Run with "visit -cli -s plot_cover_page.py"

# this assumes a "density of variation" of regios with and without presence of
# plot of the form rho ~ A + B*x where x ranges from 1 to 300, and corresponds
# to the points in the files 1,2,3,4,5,6, with 50 points each, which is the
# equivalent of the toroidal range 0..3/2pi with pi/2 per file. Furthermore,
# the fraction xfrac between the density at point 1 and 300 can be chosen to be
# a fixed fraction. Prescribing then the width of the last region present close
# to 300, the following constant can be defined:
#   int_xlo^xhi rho = const*B
# With F = A/B = (300xfrac-1)/(1-xfrac), this becomes:
#   const = [Fx + x^2/2]^xhi_xlo
# so that the x_lo of the preceding region can be calculated by keeping this
# quantity constant.
# This yields:
#   xlo = -F + sqrt(F^2 + 2 (F xhi + xhi^2/2 - const))
#   xlo = -F + sqrt((xhi+F)^2-2*const)
# which is positive for (xhi+F)^2-2*const > F^2, which implies
#   xhi > -F + sqrt(F^2 + 2*const)
# taking the positive branch of the square equation.

# set up the distribution of toroidal ranges that are plot and those that are not
xfrac = 0.2
xlo = [294]
xhi = [300]
F = (300*xfrac-1.)/(1-xfrac)
const = F*(xhi[0]-xlo[0]) + 0.5*(xhi[0]**2-xlo[0]**2)
while (xlo[len(xlo)-1] > -F + (F**2+2*const)**0.5):
    xhi.append(xlo[len(xlo)-1])
    xlo.append(-F+((xhi[len(xhi)-1]+F)**2-2*const)**0.5)

print repr(len(xhi)) + " regions, both with and without presence, with"
print "constant:     ", const
print "lower limits: ", xlo
print "upper limits: ", xhi
print

n_plots = len(xhi)/2

min_val = 0.0
max_val = 16.86

n_slices = 0
ilo = []
ihi = []
file_id = []
opacity = []

for id in range(0,n_plots):
    # set up min and max of zeta in points
    max_zeta = xhi[id*2]
    min_zeta = xlo[id*2]
    # find the file_id(s)
    file_id_loc = 0
    for jd in range(int(min_zeta),int(max_zeta+1)):
        file_id_prev = file_id_loc
        file_id_loc = (jd-1)/50+1
        if (file_id_loc != file_id_prev):
            n_slices += 1
            ilo.append((jd-1)%50+1)
            ihi.append((jd-1)%50+1)
            file_id.append(file_id_loc)
        else:
            ihi[n_slices-1] = (jd-1)%50+1
        #opacity.append((29+0.9*(min_zeta+max_zeta)/2)/299)
        opacity.append((-(1.1+299*0.1)+1.1*(min_zeta+max_zeta)/2)/299)

print repr(n_slices) + " slices with"
print "lower limits: ", ilo
print "upper limits: ", ihi
print "opacity     : ", opacity
print "file id     : ", file_id
print

print "Creating plots"
print
for id in range(0,n_slices):
    OpenDatabase("localhost:/home/toon/Documents/PHD/PB3D/Run/PLOT_CBM18/PLOT_"+repr(file_id[id])+"/Data/1_sol_pert.xmf", 0)
    AddPlot("Pseudocolor","total perturbation")
    SetActivePlots(id)
    AddOperator("IndexSelect", 0)
    IndexSelectAtts = IndexSelectAttributes()
    IndexSelectAtts.yMin = ilo[id]-1
    IndexSelectAtts.yMax = ihi[id]-1
    SetOperatorOptions(IndexSelectAtts, 0)
    PseudocolorAtts = PseudocolorAttributes()
    PseudocolorAtts.minFlag = 1
    PseudocolorAtts.maxFlag = 1
    PseudocolorAtts.min = min_val
    PseudocolorAtts.max = max_val
    PseudocolorAtts.colorTableName = "bluehot"
    PseudocolorAtts.invertColorTable = 1
    PseudocolorAtts.opacityType = PseudocolorAtts.Constant
    PseudocolorAtts.opacityVariable = ""
    PseudocolorAtts.opacity = opacity[id]
    SetPlotOptions(PseudocolorAtts)

print "Adding mesh"
print

OpenDatabase("localhost:/home/toon/Documents/PHD/PB3D/Run/PLOT_CBM18/PLOT_GRID/Data/1_sol_pert.xmf", 0)
AddPlot("Mesh", "default_grid_name")
SetActivePlots(n_slices)
AddOperator("IndexSelect", 0)
IndexSelectAtts = IndexSelectAttributes()
IndexSelectAtts.maxDim = IndexSelectAtts.ThreeD  # OneD, TwoD, ThreeD
IndexSelectAtts.dim = IndexSelectAtts.ThreeD  # OneD, TwoD, ThreeD
IndexSelectAtts.xIncr = 2
IndexSelectAtts.yMin = 2
IndexSelectAtts.yMax = 30
IndexSelectAtts.zMin = 180
IndexSelectAtts.zMax = 180
SetOperatorOptions(IndexSelectAtts, 0)

print "Making pretty"
print
AnnotationAtts = AnnotationAttributes()
AnnotationAtts.userInfoFlag = 0
AnnotationAtts.timeInfoFlag = 1
AnnotationAtts.legendInfoFlag = 0
AnnotationAtts.axes3D.triadFlag = 0
AnnotationAtts.axes3D.bboxFlag = 0
AnnotationAtts.axes3D.visible = 0
AnnotationAtts.legendInfoFlag = 0
SetAnnotationAttributes(AnnotationAtts)
View3DAtts = View3DAttributes()
View3DAtts.viewNormal = (0.351334, 0.884044, 0.30827)
View3DAtts.focus = (0, 0, 0)
View3DAtts.viewUp = (-0.126559, -0.281394, 0.95121)
View3DAtts.viewAngle = 45
View3DAtts.parallelScale = 1
View3DAtts.nearPlane = -3
View3DAtts.farPlane = 5
View3DAtts.imagePan = (0, 0.025)
View3DAtts.imageZoom = 2.8
View3DAtts.perspective = 1
SetView3D(View3DAtts)

print "Drawing plots"
print
DrawPlots()

print "Save image"
print
SaveWindowAtts = SaveWindowAttributes()
SaveWindowAtts.outputToCurrentDirectory = 1
SaveWindowAtts.outputDirectory = "."
SaveWindowAtts.fileName = "cover_page"
SaveWindowAtts.family = 1
SaveWindowAtts.format = SaveWindowAtts.PNG  # BMP, CURVE, JPEG, OBJ, PNG, POSTSCRIPT, POVRAY, PPM, RGB, STL, TIFF, ULTRA, VTK, PLY
SaveWindowAtts.width = 18000
SaveWindowAtts.height = 9000
SaveWindowAtts.screenCapture = 0
SaveWindowAtts.saveTiled = 0
SaveWindowAtts.quality = 80
SaveWindowAtts.progressive = 0
SaveWindowAtts.binary = 0
SaveWindowAtts.stereo = 0
SaveWindowAtts.compression = SaveWindowAtts.PackBits  # None, PackBits, Jpeg, Deflate
SaveWindowAtts.forceMerge = 0
SaveWindowAtts.resConstraint = SaveWindowAtts.NoConstraint  # NoConstraint, EqualWidthHeight, ScreenProportions
SaveWindowAtts.advancedMultiWindowSave = 0
SetSaveWindowAttributes(SaveWindowAtts)
SaveWindow()
