#include <iostream>
#include <iomanip>
#include <set>
#include <vector>
#include <cstring>
#include <string>

#include "random.h"

void
dfs(int n, std::vector<bool> &nodes, const std::set<std::pair<int, int> > &edges) {
    if (nodes[n])
        return;
    else {
        nodes[n] = true;
        for (std::set<std::pair<int, int> >::const_iterator ei = edges.begin(); ei != edges.end(); ++ei) {
            if ((*ei).first == n)
                dfs((*ei).second, nodes, edges);
            else if ((*ei).second == n)
                dfs((*ei).first, nodes, edges);
        }
    }
}

bool
connected(int n, const std::set<std::pair<int, int> > &edges) {
    std::vector<bool> nodes(n, false);
    dfs(0, nodes, edges);
    for (int i = 0; i < n; ++i) if (!nodes[i]) return (false);
    return (true);
}

void
make_random_connected_graph(std::mt19937 &rng, int n_nodes, int n_edges, std::set<std::pair<int, int> > &edges) {
    // generate first set of edges
    while ((int) edges.size() < n_edges) {
        int p = random_int(rng, n_nodes - 2);
        int q = p + 1 + random_int(rng, n_nodes - p - 2);
        edges.insert(std::make_pair(p, q));
    }

    // add edges until connectedness
    while (!connected(n_nodes, edges)) {
        int p = random_int(rng, n_nodes - 2);
        int q = p + 1 + random_int(rng, n_nodes - p - 2);
        edges.insert(std::make_pair(p, q));
    }
}

int
random_walk(std::mt19937 &rng, int n, int steps, const std::set<std::pair<int, int>> &edges) {
    if (steps == 0)
        return n;

    std::vector<int> neighbors;
    for (auto ei = edges.begin(); ei != edges.end(); ++ei) {
        if ((*ei).first == n)
            neighbors.push_back((*ei).second);
        else if ((*ei).second == n)
            neighbors.push_back((*ei).first);
    }

    return random_walk(rng, neighbors[random_int(rng, static_cast<int>(neighbors.size()) - 1)], steps - 1, edges);
}

void
make_problem(std::ostream &os, std::mt19937 &rng, unsigned int suffix, int n_nodes, int n_edges, float prob) {
    os << "(define (problem tire_" << n_nodes << "_" << n_edges << "_" << suffix << ")" << std::endl
       << "  (:domain tire)" << std::endl
       << "  (:objects ";
    for (int i = 0; i < n_nodes; ++i) os << "n" << i << " ";
    os << "- location)" << std::endl;

    std::set<std::pair<int, int> > edges;
    make_random_connected_graph(rng, n_nodes, n_edges, edges);
    int init = random_int(rng, n_nodes - 1);
    int goal = init;
    while (goal == init) goal = random_walk(rng, init, 100 * n_nodes, edges);

    os << "  (:init (vehicle-at n" << init << ")" << std::endl;
    for (auto ei = edges.begin(); ei != edges.end(); ++ei) {
        int p = (*ei).first, q = (*ei).second;
        os << "         (road n" << p << " n" << q << ") (road n" << q << " n" << p << ")" << std::endl;
    }
    for (int n = 0; n < n_nodes; ++n) {
        if (random_double(rng) < prob) os << "         (spare-in n" << n << ")" << std::endl;
    }
    os << "         (not-flattire)" << std::endl
       << "  )" << std::endl
       << "  (:goal (vehicle-at n" << goal << "))" << std::endl
       << "  (:metric (minimize (total-cost)))" << std::endl
       << ")" << std::endl;
}

int main(int argc, char **argv) {
    if (argc == 1) {
        usage:
        std::cout << "usage: tire [--seed <seed>] [--edges <m>] [--nodes <n>] [--prob <tire-prob>]" << std::endl;
        exit(-1);
    }

    unsigned int seed;
    int n_nodes = 0;
    int n_edges = 0;
    float prob = 0.5;

    --argc;
    ++argv;
    while (argc && (**argv == '-')) {
        if (!strcmp(*argv, "--seed")) {
            seed = std::stoi(argv[1]);
            argc -= 2;
            argv += 2;
        } else if (!strcmp(*argv, "--edges")) {
            n_edges = std::stoi(argv[1]);
            argc -= 2;
            argv += 2;
        } else if (!strcmp(*argv, "--nodes")) {
            n_nodes = std::stoi(argv[1]);
            argc -= 2;
            argv += 2;
        } else if (!strcmp(*argv, "--prob")) {
            prob = std::stof(argv[1]);
            argc -= 2;
            argv += 2;
        } else {
            goto usage;
        }
    }
    if (argc > 0) goto usage;

    std::mt19937 rng(seed);

    make_problem(std::cout, rng, seed, n_nodes, n_edges, prob);
    return (0);
}

