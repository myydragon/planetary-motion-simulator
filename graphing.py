import matplotlib.pyplot as plt
import pandas as pd
import numpy as np

numbers = pd.read_csv("output.csv", sep=",")
stuff = numbers.to_numpy()
print(numbers)
print(stuff)
print(numbers.columns.values)

numg = int(numbers.shape[1])
num = int(numg/3)
print(f"{num} is num")

names = numbers.columns.values

fig1 = plt.figure()
for i in range(0,numg,3):
    plt.plot(stuff[:,i],stuff[:,(i+1)],'-',label=names[i])
    plt.plot(stuff[-1,i],stuff[-1,(i+1)],'o')
plt.legend()
plt.show()
