from std.collections import Set
from std.python import Python, PythonObject

struct Graph(Copyable):
    var edges: List[List[Int]]

    def __init__(out self):
        self.edges = List[List[Int]]()
    
    def __init__(out self, *, copy: Self):
        self.edges = copy.edges.copy()

    def add_edge(mut self, a: Int, b: Int):
        while len(self.edges) <= a:
            self.edges.append(List[Int]())
        while len(self.edges) <= b:
            self.edges.append(List[Int]())
        self.edges[a].append(b)
        self.edges[b].append(a)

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

    def to_networkx(self) raises -> PythonObject:
        var nx = Python.import_module("networkx")
        var g = nx.Graph()
        for i in range(len(self.edges)):
            g.add_node(i)
            for neighbor in self.edges[i]:
                g.add_edge(i, neighbor)
        return g^

    def dijkstra_path_length(self, start: Int, end: Int) raises -> Int:
        var nx = Python.import_module("networkx")
        var distance = nx.dijkstra_path_length(self.to_networkx(), start, end)
        return Int(py=distance)


def part_1(var graph: Graph) raises:    
    for _ in range(19):
        graph.remove_outer_nodes()

    for i in range(len(graph.edges)):
        if len(graph.edges[i]) > 0:
            print(i, graph.edges[i], len(graph.edges[i]))

def part_2(var graph: Graph) raises:
    # https://en.wikipedia.org/wiki/Taxicab_geometry
    # Since the graph is not weighted
    # and nodes belong on a regular grid
    # graph distance between nodes is also
    # a geographic distance (Manhattan). 
    # Then, we can use a Djikstra to find 
    # the distance, and then a trilateration
    # to find the point !! 
    # So proud of this one,
    
    def taxicab_distance(x1: Int, y1: Int, x2: Int, y2: Int) -> Int:
        return abs(x1 - x2) + abs(y1 - y2)
    
    var d1 = graph.dijkstra_path_length(1, 2026)
    var d2 = graph.dijkstra_path_length(2, 2026)
    var d3 = graph.dijkstra_path_length(3, 2026)

    var x1 = 47
    var y1 = 30
    var x2 = 29
    var y2 = 59
    var x3 = 56
    var y3 = 35

    var x_lo = max(x1 - d1, max(x2 - d2, x3 - d3))
    var x_hi = min(x1 + d1, min(x2 + d2, x3 + d3))
    var y_lo = max(y1 - d1, max(y2 - d2, y3 - d3))
    var y_hi = min(y1 + d1, min(y2 + d2, y3 + d3))
    
    for x in range(x_lo, x_hi + 1):
        for y in range(y_lo, y_hi + 1):
            if taxicab_distance(x, y, x1, y1) != d1:
                continue
            if taxicab_distance(x, y, x2, y2) != d2:
                continue
            if taxicab_distance(x, y, x3, y3) != d3:
                continue
            print("candidate:", x, y)
    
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
    print("Part 1:")
    part_1(graph.copy())

    # not clean because it gives 4 candidates
    print("Part 2:")
    part_2(graph.copy())  