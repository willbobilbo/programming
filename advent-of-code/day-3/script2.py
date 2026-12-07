#! venv/bin/python3
import threading

class Vector:
    def __init__(self,v):
        self.v=v
        self.absol=((v[0]**2)+(v[1]**2))**(1/2)

    def vector(self):
        return self.v

    def abs(self):
        return self.absol

def vector_diff(v1,v2):
    v1=v1.vector()
    v2=v2.vector()
    return (v1[0]-v2[0],v1[1]-v2[1])

def get_sqr(v_list):
    pairs=[]
    for i in v_list:
        for v in v_list:
            if i!=v:
                p=set((i,v))
                if p not in pairs:
                    pairs.append(p)
    new=[]
    for pair in pairs:
        pair=list(pair)
        new.append(Vector(vector_diff(pair[0],pair[1])))
    sides=[i.abs() for i in new]
    if sides.count(min(sides))==4:
        return True
    else:
        return False

def get_quads(l):
    quads=[]
    for a in l:
        for b in l:
            for c in l:
                for d in l:
                    if (a!=b and a!=c and a!=d and b!=c and b!=d and c!=d):
                        s=set([a,b,c,d])
                        if s not in quads:
                            quads.append(s)
    return [list(i) for i in quads]


with open("data.txt","r") as file:
    lines=[i.strip() for i in file.readlines()]


coords=[]

for y,r in enumerate(lines):
    for x,v in enumerate(r):
        if v=="#":
            coords.append(Vector((x,y)))
print(len(coords))

quads=get_quads(coords)

total=0
for i in quads:
    if get_sqr(i):
        total+=1

print(total)
