def main() raises:

    var data: String

    with open("day_1.txt", "r") as f:
        data = f.read()

    var ids = [Int(i) for i in data.split("\n")]
    
    var counts = Dict[Int, Int](capacity=len(ids))

    for i in ids:
        if i not in counts:
            counts[i] = 1
        else:
            counts[i] += 1

    var pairs: List[Tuple[Int, Int]] = [(item.key, item.value) for item in counts.items()]

    sort(
        pairs,
        lambda (a: Tuple[Int, Int], b: Tuple[Int, Int]) -> Bool: a[1] > b[1],
    )

    var total_part_1: Int = 1
    var total_part_2: Int = 1

    for i, _ in pairs[:3]:
        total_part_1 *= i
    
    for i, _ in pairs[len(pairs) - 3:]:
        total_part_2 *= i

    print("Part 1:", total_part_1)
    print("Part 2:", total_part_2)