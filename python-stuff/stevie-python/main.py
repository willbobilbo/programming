#! .venv/bin/python3

import re

months={
    "January":1,
    "February":2,
    "March":3,
    "April":4,
    "May":5,
    "June":6,
    "July":7,
    "August":8,
    "September":9,
    "October":10,
    "November":11,
    "December":12}


def validation_loop(func):
    inp_str=func(get_inp=True)
    def validate():
        running=True
        while running:
            inp=input(inp_str)
            year,month,day,running=func(inp)
            running=not running
        if month in months:
            month=f"{months[month]:02}"
        return f"{year}-{month}-{day}"
    return validate

@validation_loop
def validate(inp=None,get_inp=False):
    if get_inp:
        return "Enter date: "
    pat1=re.compile(r"\b(?=(?:(?:0[13578]|1[02])/(?:0[1-9]|\d|3)|(?:0[469]|11)/(?:0[1-9]|\d|30)|02/(?:0[1-9]|1\d|2[0-9]))/\d{4}\b)(\d{2})/(\d{2})/(\d{4})\b")
    pat2=re.compile(r"\b(?=(?:(?:January|March|May|July|August|October|December)\s+(?:0[1-9]|[12]\d|3[01])|(?:April|June|September|November)\s+(?:0[1-9]|[12]\d|30)|February\s+(?:0[1-9]|1\d|2[0-9])),\s+\d{4}\b)([A-Za-z]+)\s+(\d{2}),\s+(\d{4})\b")

    match1=pat1.match(inp)
    match2=pat2.match(inp)
    if not match1 and not match2:
        return (0,0,0,False)
    elif match1 and not match2:
        return (match1.group(3),match1.group(1),match1.group(2),True)
    elif match2 and not match1:
        return (match2.group(3),match2.group(1),match2.group(2),True)

print(validate())
