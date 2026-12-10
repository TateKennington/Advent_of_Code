def parse_input(file):
    lines = [line.strip() for line in file]
    seed = lines[0].split(" ")[-1]
    start = int(lines[1].split(" ")[-1])
    length = int(lines[2].split(" ")[-1])
    return (seed, start, length)

def part1(data):
    (seed, start, length) = data
    curr = seed
    n = 1
    while len(curr) < start + length:
        for c in reversed(curr[n-1:n+n-1]):
            curr += c
        n += 1
    return curr[start-1:start+length-1]

def backtrack_index(index, seed, start):
    while not index < len(seed):
        n = 1
        while not index < len(seed) + (n*(n+1))//2:
            n += 1
        length = len(seed) + (n*(n+1)) // 2
        index = (n - 1) + ((length - 1) - index)
    return index

def part2(data):
    (seed, start, length) = data
    res = ""
    start += 100000000000000
    for i in range(0, length):
        index = backtrack_index(start + i - 1, seed, start)
        res += seed[index]
    return res


small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
