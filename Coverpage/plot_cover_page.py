# Run with "visit -cli -s plot_cover_page.py"

# This assumes 2I-1 regions in the toroidal direction, ranging from 0..3/2pi,
# corresponding to grid point 1..300, spread over 6 toroidal slices of range
# pi/2.
# Of these 2I-1 regions 1..2I-1, the I odd ones are filled and the I-1 even ones
# are empty. For example, with I=3:
#   region k    1   2   3   4   5
#             |---+---+---+---+---|
#   filled     ***     ***     ***
#   region j    1       2       3
# It is chosen for a power law variation with exponent E on the grid points.
# For region k:
#   x_lo(k) = 1 + 299*((k-1)/(2I-1))^E
#   x_hi(k) = 1 + 299*(k/(2I-1))^E
# If the regions are relabeled to only include the I full ones j, this results
# in:
#   x_lo(j) = 1+299*(2(j-1)/(2I-1))^E
#   x_hi(j) = 1+299*((2j-1)/(2I-1))^E
# which is used here.

Itot = 12
i_min = 1
i_max = 300
xlo = []
xhi = []

for id in range(0,Itot):
    xlo.append(i_min+(i_max-i_min)*(2.*id/(2.*Itot-1))**0.4)
    xhi.append(i_min+(i_max-i_min)*((2.*id+1)/(2.*Itot-1))**0.4)

print repr(len(xhi)) + " regions, both with and without presence, with"
print "lower limits: ", xlo
print "upper limits: ", xhi
print

min_val = 0.0
max_val = 16.86

n_slices = 0
ilo = []
ihi = []
file_id = []
opacity = []

for id in range(0,Itot):
    # set up min and max of zeta in points
    max_zeta = xhi[id]
    min_zeta = xlo[id]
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
            opacity.append(0.1+id*(1.0-0.1)/(Itot-1))
        else:
            ihi[n_slices-1] = (jd-1)%50+1

print repr(n_slices) + " slices with"
print "lower limits: ", ilo
print "upper limits: ", ihi
print "file id:      ", file_id
print "opacity:      ", opacity
print

###ilo = [1,1,1,1,1,1]
###ihi = [50,50,50,50,50,50]
###file_id = [1,2,3,4,5,6]
###opacity = [1.0,1.0,1.0,1.0,1.0,1.0]
###n_slices = 6

print "Creating plots"
print
for id in range(0,n_slices):
    OpenDatabase("localhost:/home/toon/Documents/PHD/Dissertation/Coverpage/HDF5/"+repr(file_id[id])+"/1_sol_pert.xmf", 0)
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
IndexSelectAtts.yMin = 0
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
View3DAtts.imageZoom = 2.8
View3DAtts.viewAngle = 45
View3DAtts.parallelScale = 1
View3DAtts.nearPlane = -3
View3DAtts.farPlane = 5
View3DAtts.imagePan = (0, 0.025)
##View3DAtts.viewNormal = (0.707,0.707, 0.0)
##View3DAtts.focus = (0, 0, 0)
##View3DAtts.viewUp = (0.0,0.0,-1.0)
##View3DAtts.imageZoom = 2.7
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
SaveWindowAtts.width = 1000
SaveWindowAtts.height = 500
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
