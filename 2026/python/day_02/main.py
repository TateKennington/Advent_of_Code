from itertools import product, islice
import math
import collections

colours = "roygbv"
colour_map = { item[1]: item[0] for item in enumerate(colours)  }

def parse_input(file):
    return [colour_map[c] for c in file.read().strip()]

def get_distance(start, end):
    dist = end - start
    if dist <= 0:
        return dist + len(colour_map)
    return dist

def part1(colours):
    current = 0
    res = 0
    for next_colour in colours:
        res += get_distance(current, next_colour)
        current = next_colour
    return res

def find_next(current, freqs):
    candidate = -1
    candidate_dist = -1
    for item in freqs:
        dist = get_distance(current, item)
        if dist > candidate_dist:
            candidate_dist = dist
            candidate = item
    return candidate

def part2(colours):
    res = 0
    current = 0
    freqs = collections.Counter(colours)
    while len(freqs) > 0:
        next_colour = find_next(current, freqs)
        dist = get_distance(current, next_colour)
        res += dist + len(colour_map) * (freqs[next_colour] - 1)
        del freqs[next_colour]
        current = next_colour
    return res

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
