import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

step = 0.1

numbers = pd.read_csv("earthmoon_output.csv", sep=",")
stuff = numbers.to_numpy()[:,4] - numbers.to_numpy()[:,1]
index = np.where((stuff[1:] < 0) & (stuff[:-1] > 0))[0] + 1
correction = np.abs(stuff[index]) / np.abs(stuff[index] - stuff[index-1])
print("earth-moon:", step * (index + 1 - correction))


step = 3

numbers = pd.read_csv("earthsun_output.csv", sep=",")
stuff = numbers.to_numpy()[:,4] - numbers.to_numpy()[:,1]
index = np.where((stuff[1:] < 0) & (stuff[:-1] > 0))[0] + 1
correction = np.abs(stuff[index]) / np.abs(stuff[index] - stuff[index-1])
print("sun-earth:", step * (index + 1 - correction))