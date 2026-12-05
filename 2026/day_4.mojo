from std.collections import Set
from max.algorithm import parallelize
from std.itertools import repeat


def does_instruction_fit_barcode(instruction: String, barcode: String) -> Bool:
    var n_repetition = (len(barcode.codepoints())//len(instruction.codepoints())) + 1
    var repeated_instruction = ""
    for s in repeat(instruction, times = n_repetition):
        repeated_instruction += s
    for i in range(len(barcode.codepoints())):
        if barcode[codepoint=i] == "?":
            continue
        if barcode[codepoint=i] != repeated_instruction[codepoint=i]:
            return False
    return True


def process_barcode(barcode: String) -> String:
    
    var unique_characters = Set([String(char) for char in barcode]) - Set("?")
    
    if len(unique_characters) == 0:
        return "x"

    if len(unique_characters) == 1:
        # for loop with 1 element
        # because we cannot raise errors while parralelizing
        for char in unique_characters:
            return char

    print(barcode, unique_characters)

    # TODO: 
    # either find a clever trick
    # or brute force

    return ""

def main() raises:
    
    var data = """rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???"""

    # parrallelize using MAX
    var barcodes = [String(line) for line in data.splitlines()]   
    var results = List[String](length=len(barcodes), fill="")
    def work(i: Int) {imm barcodes, mut results} -> None:
        results[i] = process_barcode(barcodes[i])
    parallelize(work, len(barcodes))

    print(results)

    print(does_instruction_fit_barcode("rgb", "rgbrgbrgbr"))