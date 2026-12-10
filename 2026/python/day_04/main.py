def parse_input(file):
    res = []
    for line in file:
        res.append(line.strip())
    return res

def check(prefix, rest):
    prefix = list(prefix)
    for i, c in enumerate(rest):
        p = prefix[i % len(prefix)]
        if not c == p and not c == '?':
            if p == '?':
                prefix[i % len(prefix)] = c
            else:
                return False
    return True

def part1(lines):
    res = 0
    for line in lines:
        for i in range(1, len(line) + 1):
            if check(line[:i], line[i:]):
                res += i
                break
    return res

def part2(lines):
    barcode = ""
    for line in lines:
        barcode = barcode + line
    for i in range(1, len(barcode) + 1):
        if check(barcode[:i], barcode[i:]):
            return i

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
