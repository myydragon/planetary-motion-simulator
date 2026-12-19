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

fig1 = plt.figure()
steprange = np.arange(1, steps+1)
plt.plot(steprange, periods, label="simulation's period")
plt.plot(steprange, 4332.59*np.ones_like(steprange),label="actual period")
plt.xlabel("step (days)")
plt.ylabel("period (days)")
plt.legend()
plt.show()
