from copy import deepcopy

def parse_input(file):
    res = []
    for line in file:
        parts = line.strip().split(" ")
        key = parts[0]
        if len(parts) == 5:
            src = parts[-1]
            [x, y] = parts[-3].split(",")
            dist = (int(x), int(y))
            res.append(('from', key, src, dist))
        elif len(parts) == 6:
            res.append(('between', key, parts[-1], parts[-3]))
        elif len(parts) == 4:
            [x, y] = parts[-1].split(",")
            res.append(('at', key, (int(x), int(y))))
        else:
            print("Uh oh")
    return res

#def evaluate(nodes, key, cache = {}):
#    if key in cache:
#        return cache[key]
#    node = nodes[key]
#    res = None
#    if node[0] == 'at':
#        res = node[1]
#    elif node[0] == 'from':
#        lhs = evaluate(nodes, node[1], cache)
#        dist = node[2]
#        res = (lhs[0] + dist[0], lhs[1] + dist[1])
#    elif node[0] == 'between':
#        lhs = evaluate(nodes, node[1], cache)
#        rhs = evaluate(nodes, node[2], cache)
#        res = ((lhs[0] + rhs[0]) // 2, (lhs[1] + rhs[1]) // 2)
#    else:
#        print("Uh oh")
#    cache[key] = res
#    return res

def evaluate(nodes, target):
    nodes = deepcopy(nodes)
    for a in nodes:
        for b in nodes:
            if a[0] == 'between' and b[0] == 'between':
                diff = set([a[1], a[2], a[3]]) ^ set([b[1], b[2], b[3]])
                if len(diff) == 2:
                    [x, y] = [item for item in diff]
                    nodes.append(("eq", x, y))
    values = {}
    while target not in values:
        for node in nodes:
            key = node[1]
            if node[0] == 'at' and key not in values:
                values[key] = node[2]
                print("at", key)
            elif node[0] == 'eq':
                if node[2] in values and key not in values:
                    values[key] = values[node[2]]
                    print('eq', key)
                if key in values and node[2] not in values:
                    values[node[2]] = values[key]
                    print('eq', node[2])
            elif node[0] == 'from':
                if node[2] in values and key not in values:
                    src = values[node[2]]
                    values[key] = (src[0] + node[3][0], src[1] + node[3][1])
                    print("from", key)
                if key in values and node[2] not in values:
                    dest = values[key]
                    values[node[2]] = (dest[0] - node[3][0], dest[1] - node[3][1])
                    print("from", node[2])
            elif node[0] == 'between':
                lhs_key = node[2]
                rhs_key = node[3]
                if lhs_key in values and rhs_key in values and key not in values:
                    lhs = values[lhs_key]
                    rhs = values[rhs_key]
                    values[key] = ((lhs[0] + rhs[0]) / 2, (lhs[1] + rhs[1]) / 2)
                    print("between", key)
                if lhs_key in values and key in values and rhs_key not in values:
                    lhs = values[lhs_key]
                    val = values[key]
                    values[rhs_key] = (2*val[0] - lhs[0], 2*val[1] - lhs[1])
                    print("between", rhs_key)
                if rhs_key in values and key in values and lhs_key not in values:
                    rhs = values[rhs_key]
                    val = values[key]
                    values[lhs_key] = (2*val[0] - rhs[0], 2*val[1] - rhs[1])
                    print("between", lhs_key)
    return values[target]

def part1(nodes):
    return evaluate(nodes, "SHOVEL")

def part2(nodes):
    return evaluate(nodes, "PB")

small_input = parse_input(open("input-small.txt"))
large_input = parse_input(open("input.txt"))

print("Part 1")
#print(part1(small_input))
#print(part1(large_input))

print("Part 2")
#print(part2(small_input))
print(part2(large_input))
