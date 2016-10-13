from numpy import genfromtxt, array, size, zeros, amin, amax
from mayavi.mlab import outline, mesh, points3d, savefig, colorbar, axes, savefig, figure, view

nplt = 1
npnty = -1
with open("Data/last_fs_pert.dat") as f:
    for line in f:
        if (npnty < 0):
            if (line.strip()[0] == "#"):
                npnty = 0
        else:
            if (not line.strip()):
                break
            else:
                npnty += 1
data = genfromtxt("Data/last_fs_pert.dat")
dims = array([size(data,0)/npnty,npnty,nplt])

X = zeros(dims)
Y = zeros(dims)
Z = zeros(dims)
for i in range(0,dims[0]):
    for j in range(0,dims[2]):
        X[i,:,j] = data[npnty*i:npnty*(i+1),j]
        Y[i,:,j] = data[npnty*i:npnty*(i+1),nplt+j]
        Z[i,:,j] = data[npnty*i:npnty*(i+1),nplt*2+j]

minZ = amin(Z)
maxZ = amax(Z)

fig = figure(size=(2590,1920),bgcolor=(1,1,1))

for j in range(0,dims[2]):
    mesh(X[:,:,j],Y[:,:,j],Z[:,:,j],vmin=minZ,vmax=maxZ,color=(0.8,0.8,0.8),figure=fig)
#outline()
#colorbar()
#axes()
#view(distance=3,azimuth=45,elevation=90)
view(distance=4)
savefig('last_fs_pert_Hmode.png')
def pause():
    programPause = raw_input("Paused. Press enter...")
#pause()
