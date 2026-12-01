#! venv/bin/python3

with open("data.txt","r") as file:
    lines=[int(i.strip()) for i in file.readlines()]
    ulines=set(lines)
    clines=[[i, lines.count(i)] for i in ulines]
slines=sorted(clines,key=lambda x: x[1])
print(slines[0][0]*slines[1][0]*slines[2][0])
