from std.collections import Set

struct Graph(Copyable):
    var edges: List[List[Int]]
    var coords: List[Optional[Tuple[Int, Int]]]

    def __init__(out self):
        self.edges = List[List[Int]]()
        self.coords = List[Optional[Tuple[Int, Int]]]()
    
    def __init__(out self, *, copy: Self):
        self.edges = copy.edges.copy()
        self.coords = copy.coords.copy()

    def add_edge(mut self, a: Int, b: Int):
        while len(self.edges) <= a:
            self.edges.append(List[Int]())
        while len(self.edges) <= b:
            self.edges.append(List[Int]())
        self.edges[a].append(b)
        self.edges[b].append(a)

    def add_coord(mut self, i: Int, coord: Tuple[Int, Int]):
        # coord has the same length as edges
        while len(self.coords) < len(self.edges):
            self.coords.append(Optional[Tuple[Int, Int]]())
        self.coords[i] = coord

    def remove_outer_nodes(mut self):
        var maximum_edges = 0
        for i in range(len(self.edges)):
            maximum_edges = max(maximum_edges, len(self.edges[i]))

        var edges_to_drop = Set[Int]()        
        for i in range(len(self.edges)):
            if (len(self.edges[i])) < maximum_edges:
                edges_to_drop.add(i)

        for i in edges_to_drop:
            self.edges[i] = List[Int]()

        for i in range(len(self.edges)):
            var previous_edges = self.edges[i].copy()
            self.edges[i] = [
                edge for edge in previous_edges
                if edge not in edges_to_drop
            ]    

    def infer_coords_from_neighbours(mut self):
        var all_neighs_have_coord: Bool
        for i in range(len(self.edges)):
            all_neighs_have_coord = True
            if len(self.edges[i]) == 0:
                continue
            for neigh in self.edges[i]:
                if not self.coords[neigh]:
                    all_neighs_have_coord = False
            if all_neighs_have_coord:
                print(i, self.edges[i])
            # seems like its not going to work ...

def part_1(var graph: Graph) raises:    
    for _ in range(19):
        graph.remove_outer_nodes()

    for i in range(len(graph.edges)):
        if len(graph.edges[i]) > 0:
            print(i, graph.edges[i], len(graph.edges[i]))

def part_2(var graph: Graph) raises:
    graph.add_coord(1, (47, 30))
    graph.add_coord(2, (29, 59))
    graph.add_coord(3, (56, 35))
    
    for _ in range(1):
        graph.infer_coords_from_neighbours()

def main() raises:

    var data: String
    with open("day_6.txt", "r") as f:
        data = f.read()

    var graph = Graph()

    for multiedge in data.splitlines():
        var inpout = multiedge.split("-")
        var inp = inpout[0]
        var out = inpout[1]
        for o in out.split(","):
            graph.add_edge(Int(inp), Int(o))

    # not clean because of hardcoded 19
    part_1(graph.copy())
    part_2(graph.copy())

        