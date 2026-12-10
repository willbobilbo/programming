#! /usr/bin/python3
# use "objdump -M intel -d flag > dump.txt" to get dump...

def get_byte(l):
    return int(l[5:9],16)

with open("dump.txt","r") as file:
    lines=[i.strip() for i in file.readlines()]

new_lines=[]
for line in lines:
    if "BYTE PTR" in line:
        new_lines.append(line.split()[-1])

new_lines=new_lines[1:]
new_lines=sorted(new_lines, key=get_byte, reverse=True)
flag=''.join(chr(int(i[11:],16)) for i in new_lines)
print(f"GooseCTF{'{'}{flag}{'}'}")
