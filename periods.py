import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

steps = 200

periods = np.zeros(steps)

for i in range(1,steps+1):
    numbers = pd.read_csv("output%d.csv"%i, sep=",")
    stuff = numbers.to_numpy()[:,4] - numbers.to_numpy()[:,1]
    index = np.where((stuff[1:] < 0) & (stuff[:-1] > 0))[0] + 1
    correction = np.abs(stuff[index]) / np.abs(stuff[index] - stuff[index-1])
    periods[i-1] = i * (index + 1 - correction)

"""
numbers = pd.read_csv("output.csv", sep=",")
stuff = numbers.to_numpy() # change the input into a numpy array
numg = int(numbers.shape[1]) # the number of columns
num = int(numg/3) # the number of objects; divided by three because three coordinates per object
names = numbers.columns.values # the names of the objects (times three) in an array
"""
fig1 = plt.figure()
steprange = np.arange(1, steps+1)
plt.plot(steprange, periods)
plt.plot(steprange, 4332.59*np.ones_like(steprange))
plt.show()
