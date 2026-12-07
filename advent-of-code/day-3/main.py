#! venv/bin/python3


class Coordinate:
    def __init__(self,x,y):
        self._x=x
        self._y=y

    def get_coord(self):
        return (self._x,self._y)

    def get_x(self):
        return self._x

    def get_y(self):
        return self._y

class Vector:
    def __init__(self,c1,c2):
        self._c1=c1
        self._c2=c2

    def get_length(self):
        return int((((c1.get_x()-c2.get_x())**(2))+((c1.get_y()-c2.get_y())**(2)))**(1/2))

class Square:
    def __init__(self,v1,v2):
        self._v1=v1
        self._v2=v2

    def get_vect(self):
        pass

c1=Coordinate(0,0)
c2=Coordinate(3,0)
v1=Vector(c1,c2)
print(v1.get_length())
