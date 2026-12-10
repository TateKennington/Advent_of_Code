from itertools import product

def parse_input(file):
    res = []
    content = file.read().strip()
    for op in content.split(' '):
        if op == '[bksp]':
            res.append(('bksp'))
        elif op == '[oct]':
            res.append(('oct'))
        elif op.startswith('[*'):
            res.append(('mult', int(op[2])))
        elif op.startswith("[/"):
            res.append(('div', int(op[2])))
        elif op[2] == "-":
            res.append(('replace', int(op[1]), int(op[4])))
        elif op[2] == ']':
            res.append(('append', int(op[1])))
        else:
            print("Uh oh", op)
    return res

def oct(num):
    exp = 1
    res = 0
    while num > 0:
        res += (num % 8) * exp
        num = num // 8
        exp *= 10
    return res

def replace(num, src, dest):
    if num == 0 and src == 0:
        return dest

    res = 0
    exp = 1
    while num > 0:
        curr = num % 10
        if curr == src:
            res += dest * exp
        else:
            res += curr * exp
        num = num // 10
        exp *= 10
    return res

def process(num, op):
    res = num
    if op == 'oct':
        res = oct(res)
    elif op == 'bksp':
        res = res // 10
    elif op[0] == 'append':
        res = res * 10 + op[1]
    elif op[0] == 'replace':
        res = replace(res, op[1], op[2])
    elif op[0] == 'mult':
        res = res * op[1]
    elif op[0] == 'div':
        res = res // op[1]
    else:
        print("Uh oh")

    if res > 9999:
        return num

    return res

def part1(ops):
    res = { 0: True }
    for i in range(0, 3):
        keys = [key for key in res.keys()]
        for num in keys:
            for op in ops:
                value = process(num, op)
                res[value] = True
    return sum(res.keys())

def part2(ops):
    res = { 0: True }
    i = 1
    while True:
        added = False
        keys = [key for key in res.keys()]
        for num in keys:
            for op in ops:
                value = process(num, op)
                added = added or not value in res
                res[value] = True
        if not added:
            break
        i += 1
    return sum(res.keys())

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
