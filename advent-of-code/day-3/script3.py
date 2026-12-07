#! venv/bin/python3
import threading


with open("data.txt","r") as file:
    lines=[i.strip() for i in file.readlines()]

coords=[]
for y,r in enumerate(lines):
    for x,v in enumerate(r):
        if v=="#":
            coords.append((x,y))

cs=set(coords)
total=0

for p0 in coords:
    for p1 in coords:
        r0,c0=p0
        r1,c1=p1

        dr0=r1-r0
        dc0=c1-c0

        dr1=-dc0
        dc1=dr0
        
        r2,c2=r0+dr1,c0+dc1
        r3,c3=r0+dr1+dr0,c0+dc1+dc0
    

        if p0!=p1 and r0<=r1 and c0<c1 and (r2,c2) in cs and (r3,c3) in cs:
            total+=1

print(total)
