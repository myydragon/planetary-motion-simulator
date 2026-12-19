# planetary-motion-simulator
The final project for Scientific Computing 2

This program simulates an n-body gravitational system using the Velocity Verlet algorithm. There are input files for the Sun and Jupiter, the Sun and the Earth, the Earth and the Moon, and the Sun and all the planets of our solar system. 

## Compilation and execution

The program can be compiled using

`gfortran forces_mod.f90 acceleration_mod.f90 verlet_mod.f90 planet_simulator.f90`

and then ran with

`./a.out input.txt output.csv`

where "input.txt" is to be replaced with the name of the file with the input data and "output.csv" with the name of the desired output file. The Python program that plots the graph reads from a file called output.csv.

## The files

planet_simulator.f90 reads the input file, does the loop for the algorithm and writes it into the output file.

verlet_mod.f90 implements the algorithm.

acceleration_mod.f90 calculates the accelerations of the objects.

forces_mod.f90 calculates the forces affecting each object.

graphing.py reads the output file and creates a 2d graph with the orbits of each object.

The txt files include inputs different combinations of objects within the solar system.

correction.py was used to calculate the periods of the Moon-Earth and Sun-Earth systems.
loops.sh and periods.py were used to see how the length of the time step affects Jupiter's orbital period around the Sun.

## Input file structure

An input file should have the following structure:

> the number of objects  
> length of the time steps, total number of steps  
> how often to print information on the screen, how often to write into the output file  
> name, mass, x, y, z, vx, vy, vz of each object on their own lines

