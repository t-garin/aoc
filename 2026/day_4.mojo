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

def is_different_excluding_question_mark(a: String, b: String) -> Bool:
    if (a == "?") and (b == "?"):
        return True
    else:
        return a != b

def process_barcode(barcode: String) -> Int:

    var L = len(barcode.codepoints())

    for modulo in range(1, L + 1):

        # all chars at the same modulo position must be equal
        var all_indices_at_same_modulo_position = Dict[Int, List[Int]]()
        for i in range(L):
            
            all_indices_at_same_modulo_position[i % modulo].append(i)


        print(all_indices_at_same_modulo_position)
            

            
    
    var to_print = ""
    for i in range(L):
        to_print += String(i % 3)
    print("", barcode, "\n", to_print, "\n\n")

    var unique_characters = Set([String(char) for char in barcode]) - Set("?")
    
    if (
        (len(unique_characters) == 0) 
        or (len(unique_characters) == 1)
    ):
        return 1

    return 0

def main() raises:
    
    var data = """rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???"""

    # parrallelize using MAX
    var barcodes = [String(line) for line in data.splitlines()]   
    var results = List[Int](length=len(barcodes), fill=0)
    def work(i: Int) {imm barcodes, mut results} -> None:
        results[i] = process_barcode(barcodes[i])
    parallelize(work, len(barcodes))

    print(results)

    print(does_instruction_fit_barcode("rgb", "rgbrgbrgbr"))