#include "globals.h"
#include "state.h"
#include "successor_generator.h"

#include <vector>

using namespace std;

void SuccessorGenerator::generate_successors(const State &curr, vector<State> &succs, vector<int> &costs) {

    vector<pair<int, int> > neighbors;
    get_neighbor_costs(curr.location, neighbors);
    for (auto & neighbor : neighbors) {
        succs.emplace_back(curr, neighbor.first);
        costs.push_back(neighbor.second);
    }
}

void SuccessorGenerator::get_neighbor_costs(int curr_loc, vector<pair<int, int> > &neighbors) {
    for (int i = 0; i < g_graph[curr_loc].size(); ++i) {
        int cost = g_graph[curr_loc][i];
        if (cost != NOT_CONNECTED) {
            neighbors.emplace_back(i, cost);
        }
    }
}
