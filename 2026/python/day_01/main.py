from itertools import product, islice
import math

def parse_input(file):
    freqs = {}
    for line in file:
        id = int(line)
        freqs.setdefault(id, 0)
        freqs[id] += 1
    return freqs

def process(freqs, should_reverse):
    sorted_freqs = sorted(freqs.items(), key = lambda item: item[1], reverse=should_reverse)
    return math.prod([item[0] for item in islice(sorted_freqs, 3)])

def part1(freqs):
    return process(freqs, True)

def part2(freqs):
    return process(freqs, False)

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
