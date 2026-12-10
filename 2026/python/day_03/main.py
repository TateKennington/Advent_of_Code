from itertools import product, islice
import math
import collections

def parse_input(file):
    grid = {}
    row = 0
    for line in file:
        col = 0
        for c in line:
            if c == '#':
                grid[row, col] = True
            col += 1
        row += 1
    return (row, grid)

def part1(data):
    size, grid = data
    res = 0
    for row, col in grid.keys():
        for step in range(1, min(size, size - row, size - col)):
            if (row + step, col) in grid and (row, col + step) in grid and (row + step, col + step) in grid:
                res += 1
    return res

def part2(data):
    size, grid = data
    res = 0
    for start_row, start_col in grid.keys():
        for end_row, end_col in grid.keys():
            x_offset = end_row - start_row
            y_offset = end_col - start_col
            if x_offset == 0 and y_offset == 0:
                continue

            if (start_row - y_offset, start_col + x_offset) in grid and (start_row + x_offset - y_offset, start_col + x_offset + y_offset) in grid:
                res += 1
    return res // 4

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input))
print(part2(large_input))
