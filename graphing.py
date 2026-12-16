import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

numbers = pd.read_csv("output.csv", header=None, sep=",")
stuff = numbers.to_numpy()
print(numbers)
print(stuff)

numg = int(numbers.shape[1])
num = int(numg/3)
print(f"{num} is num")


fig1 = plt.figure()
for i in range(0,numg,3):
    plt.plot(stuff[:,i],stuff[:,(i+1)],'-')
    plt.plot(stuff[-1,i],stuff[-1,(i+1)],'o')

plt.show()
