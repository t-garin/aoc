def count_squares(data: String, allow_rotation: Bool) -> Int:
    var lines = data.split("\n")
    var treemap = [[char for char in line] for line in lines]
    var nrow = len(treemap)
    var ncol = len(treemap[0])

    var max_square_size = min(nrow, ncol)
    var max_rotation: Int
    
    # trc: top right corner
    var trc_row: Int
    var trc_col: Int
    # blc: bottom left corner
    var blc_row: Int
    var blc_col: Int    
    # brc: bottom right corner
    var brc_row: Int
    var brc_col: Int

    var counter: Int = 0
    for row in range(nrow):
        for col in range(ncol):
            
            # tlc: top left corner
            ref tlc = treemap[row][col]

            if not (tlc == "#"):
                continue
            
            for s in range(1, max_square_size + 1):
                
                max_rotation = s if allow_rotation else 1

                for r in range(max_rotation):

                    trc_row = row + r
                    trc_col = col + s - r
                    blc_row = row + s - r
                    blc_col = col - r
                    brc_row = row + s
                    brc_col = col + s - 2*r

                    if not (
                        (0 <= trc_row < nrow)
                        and
                        (0 <= blc_row < nrow)
                        and
                        (0 <= brc_row < nrow)
                        and
                        (0 <= trc_col < ncol)
                        and
                        (0 <= blc_col < ncol)
                        and
                        (0 <= brc_col < ncol)
                    ):
                        continue

                    ref trc = treemap[trc_row][trc_col]
                    ref blc = treemap[blc_row][blc_col]
                    ref brc = treemap[brc_row][brc_col]

                    if ((trc == "#") and (blc == "#") and (brc == "#")):
                        counter += 1
        
    return counter

def main() raises:

    var data: String
    with open("day_3.txt", "r") as f:
        data = f.read()

    print("Part 1:", count_squares(data, allow_rotation = False))
    print("Part 2:", count_squares(data, allow_rotation = True))
                    