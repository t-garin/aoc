from std.itertools import cycle
from std.collections import Counter

def move_along_waypoints(data: String) raises -> Int:

    var instructions = [char for char in data]
    var colors = ["r", "o", "y", "g", "b", "v"]
    var waypoints = cycle(colors)

    var current_waypoint: String = next(waypoints)
    var current_waypoint_index: Int = 0
    var distance_since_last_instruction: Int = 0
    for instruction in instructions:

        while current_waypoint != instruction:
            current_waypoint = next(waypoints)
            current_waypoint_index += 1
            distance_since_last_instruction += 1

        if distance_since_last_instruction == 0:
            current_waypoint_index += 6

        distance_since_last_instruction = 0
    
    return current_waypoint_index
        
def main() raises:
    var data: String
    with open("day_2.txt", "r") as f:
        data = f.read()

    print("Part 1:", move_along_waypoints(data))
    
    var counts = Counter([String(char) for char in data])
    var rearanged = String()

    for color in ["r", "v", "b", "g", "y", "o"]:
        for _ in range(counts[color]):
            rearanged += color

    print("Part 2:", move_along_waypoints(rearanged))