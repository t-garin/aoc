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
    # graph.add_coord(1, (47, 30))
    # graph.add_coord(2, (29, 59))
    # graph.add_coord(3, (56, 35))
    
    print(graph.dijkstra_path_length(1, 2026))
    print(graph.dijkstra_path_length(2, 2026))
    print(graph.dijkstra_path_length(3, 2026))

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

    print("Part 2:")
    part_2(graph.copy())

        