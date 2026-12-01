from std.collections import Counter
from std.collections.counter import CountTuple

def get_total(counts: Span[CountTuple[Int], origin=_]) -> Int:
    var total: Int = 1
    for pair in counts:
        total *= pair._value
    return total

def main() raises:
    var data: String
    with open("day_1.txt", "r") as f:
        data = f.read()
    var ids = [Int(i) for i in data.split("\n")]
    var counts = Counter(ids)
    var sorted_counts = counts.most_common(len(counts))
    print("Part 1:", get_total(sorted_counts[:3]))
    print("Part 2:", get_total(sorted_counts[len(sorted_counts) - 3:]))