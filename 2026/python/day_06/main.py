from copy import deepcopy
import math

def add_edge(nodes, src, dest):
    if not src in nodes:
        nodes[src] = set()
    nodes[src].add(dest)

def remove_node(nodes, src):
    for dest in nodes[src]:
        nodes[dest].remove(src)
    del nodes[src]

def parse_input(file):
    res = {}
    for line in file:
        [src, rest] = line.strip().split("-")
        dests = rest.split(",")
        for dest in dests:
            add_edge(res, int(src), int(dest))
            add_edge(res, int(dest), int(src))
    return res

def part1(nodes):
    nodes = deepcopy(nodes)
    while True:
        keys = [key for key in nodes.keys() if len(nodes[key]) < 4]
        for src in keys:
            if len(nodes[src]) < 4:
                remove_node(nodes, src)
        if len(nodes) == 1:
            break;
    return nodes

def find_corner(nodes):
    for key in nodes.keys():
        if len(nodes[key]) == 2:
            return key;

def find_opposite(nodes, src, prev):
    for key in nodes[src]:
        if key != prev and len(nodes[prev] & nodes[key]) == 1:
            return key

def find_perpendicular(nodes, src, prev):
    for key in nodes[src]:
        if key != prev and len(nodes[prev] & nodes[key]) == 2:
            return key

def part2(nodes, id_1_pos, id_2_pos, id_3_pos, target):
    corner = find_corner(nodes)
    res = {}
    curr = (0, 0)
    
    adj = [key for key in nodes[corner]]
    next_corner = adj[0]
    prev_corner = corner
    while corner:
        res[corner] = curr
        curr = curr[0] + 1, curr[1]
        prev = corner

        x = find_perpendicular(nodes, corner, next_corner or prev_corner)
        while x:
            res[x] = curr
            prev, x = x, find_opposite(nodes, x, prev)
            curr = (curr[0]+1, curr[1])
        curr = (0, curr[1] + 1)
        if not next_corner:
            break
        prev_corner = corner
        corner = next_corner
        next_corner = find_opposite(nodes, corner, prev_corner)

    print(res[2][0] - res[1][0], res[2][1] - res[1][1])
    print(id_2_pos[0] - id_1_pos[0], id_2_pos[1] - id_1_pos[1])

    print(res[target][0] - res[1][0], res[target][1] - res[1][1])
    return

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
print(part1(small_input))
print(part1(large_input))

print("Part 2")
print(part2(small_input, (11, 20), (10, 22), (12, 20), 6))
print(part2(large_input, (47, 30), (29, 59), (56, 35), 2026))

# -13 25
