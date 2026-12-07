#! venv/bin/python3

class Square:
    def __init__(self,c1,c2,c3,c4):
        self.coords=[c1,c2,c3,c4]

    def is_square(self,lines):
        ret=True
        for i in self.coords:
            if lines[i[1]][i[0]]!="#":
                ret=False
        return ret


SIZE=141

with open("data.txt","r") as file:
    lines=[i.strip() for i in file.readlines()]

squares=[]

for y,r in enumerate(lines):
    for x,v in enumerate(r):
        if v == "#":
            maxx=SIZE-x
            maxy=SIZE-y
            maxl=min([maxx,maxy])
            for i in range(1,maxl):
                c1=(x,y)
                c2=(x+i,y)
                c3=(x,y+i)
                c4=(x+i,y+i)
                squares.append(Square(c1,c2,c3,c4))

newsq=[i.is_square(lines) for i in squares]
print(newsq.count(True))

