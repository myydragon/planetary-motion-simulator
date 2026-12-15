import matplotlib.pyplot as plt
import pandas as pd

numbers = pd.read_csv("output.csv", header=None, sep=",")
stuff = numbers.to_numpy()

numg = int(numbers.shape[1])
num = int(numg/3)
print(f"{num} is num")
data = []

for i in range(0,numg,3):
    data.append(stuff[:,i:(i+3)])


print(data)






fig1 = plt.figure()
plt.plot(data[1][0],data[1][1], 'b-')
#plt.ylabel("temperature (celsius)") 
#plt.xlabel("week")
plt.show()

