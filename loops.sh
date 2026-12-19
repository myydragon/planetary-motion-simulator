#!/bin/bash

for step in {1..200}
do
fname="input${step}.txt"
fnameout="output${step}.csv"
stepcount=$((5000/$step))
cat > $fname << EOF
2
${step},${stepcount}
50,1
Sun,1.988e30,0,0,0,0,0,0
Jupiter,1.898e27,803e9,0,0,0,-12.64,0
EOF
./a.out $fname $fnameout
done

