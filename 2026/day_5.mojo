from std.collections import Set

def apply_button(button_raw: String, display: String, digits_limit: Optional[Int]) raises -> String:

    var button = button_raw.replace("[", "").replace("]", "")
    var a: String
    var b: String
    var initial = display
    var result: String

    match button:
        case "bksp":
            if len(display.codepoints()) == 1:
                result = "0"
            else:
                result = String(display[codepoint=:len(display.codepoints()) - 1])
                
        case "oct":
            a = oct(Int(display))
            result = String(a[codepoint=2:])

        case value if "*" in value:
            # *A
            a = String(button[codepoint=1:])
            result = String(Int(display) * Int(a))

        case value if "/" in value:
            # /A
            a = String(button[codepoint=1:])
            result = String(Int(display) // Int(a))

        case value if "->" in value:
            # A->B           
            var numbers = button.split("->")
            a, b = String(numbers[0]), String(numbers[1])
            result = String(display.replace(a, b))

        case _:
            # A
            if display == "0":
                result = button
            else:
                result = display + button

    if (
        (digits_limit is not None) and 
        (len(result.codepoints()) > digits_limit.value())
    ):
        return initial
    else:
        return result


def part_1(data:String) raises -> Int:
    var buttons = data.split(" ")
    var n = len(buttons)
    var display1: String
    var display2: String
    var display3: String
    var all_possible_displays = List[String]()
    for i in range(n):
        display1 = apply_button(String(buttons[i]), "0", digits_limit = None)
        all_possible_displays.append(display1)
        for j in range(n):
            display2 = apply_button(String(buttons[j]), display1, digits_limit = None)
            all_possible_displays.append(display2)
            for k in range(n):
                display3 = apply_button(String(buttons[k]), display2, digits_limit = None)
                all_possible_displays.append(display3)
    var total: Int = 0
    for display in Set(all_possible_displays):
        total += Int(display)
    return total


def part_2(data: String) raises -> Int:
    var buttons = data.split(" ")
    var visited = Set[String]("0")
    var queue: List[String] = ["0"]
    var initial: String
    var result: String

    while len(queue) > 0:
        initial = queue.pop()
        for button in buttons:
            result = apply_button(
                String(button), 
                String(initial), 
                digits_limit = 4
            )
            if result not in visited:
                visited.add(result)
                queue.append(result)

    var total: Int = 0
    for display in visited:
        total += Int(display)
    return total


def main() raises:

    var data: String
    with open("day_5.txt", "r") as f:
        data = f.read()

    print("Part 1:", part_1(data))
    print("Part 2:", part_2(data))
