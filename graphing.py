import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

numbers = pd.read_csv("output.csv", sep=",")
stuff = numbers.to_numpy() # change the input into a numpy array
numg = int(numbers.shape[1]) # the number of columns
num = int(numg/3) # the number of objects; divided by three because three coordinates per object
names = numbers.columns.values # the names of the objects (times three) in an array

fig1 = plt.figure()
ax = fig1.add_subplot()
for i in range(0,numg,3):
    plt.plot(stuff[:,i],stuff[:,(i+1)],'-',label=names[i]) # draw the path of the object in x-y- coordinates and name it with its name
    plt.plot(stuff[-1,i],stuff[-1,(i+1)],'o') # draw a dot on the object's final position
plt.legend()
ax.set_aspect('equal', adjustable='box') # make the axes of equal scale
plt.show()
