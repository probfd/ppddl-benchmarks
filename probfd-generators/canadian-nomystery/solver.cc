/*********************************************************************
 * Author: Hootan Nakhost, adapted from LAMA's code
 *********************************************************************/
#include "solver.h"
#include "globals.h"
#include "successor_generator.h"

#include <algorithm>
#include <cassert>
#include <climits>
#include <iostream>
#include <vector>
#include <random>

using namespace std;

void Solver::solve(vector<State>& states) {
    for (State& state : states) {
        SearchNode node = search_space.get_node(&state);
        node.open_initial(0);
        open_list.insert(0, node.get_state_buffer());
    }

    while (step() != SOLVED);
}

int Solver::step() {
    bool complete = false;
    SearchNode node = fetch_next_node(complete);
    // TODO: also check for initial state
    if (complete) {
        return SOLVED;
    }

    vector<State> successors;
    vector<int> costs;
    g_successor_generator.generate_successors(node.get_state(), successors,
                                              costs);
    for (int i = 0; i < successors.size(); i++) {
        // generated_states++;

        SearchNode succ_node = search_space.get_node(&successors[i]);
        int cost = costs[i];

        if (succ_node.is_dead_end()|| succ_node.is_closed()) {
            // No need to investigate further.
            continue;
        }

        if (succ_node.is_open()) {
            // Node is open, so we do not have to re-evaluate it.
            // However, we may have reached it on a cheaper path
            // than previously.
            if (node.get_h() + cost < succ_node.get_h()) {
                succ_node.reopen(node.get_h() + cost);
                open_list.insert(succ_node.get_h(), succ_node.get_state_buffer());
            }
        } else {
            // We have not seen this state before.
            // Evaluate and create a new node.
            // evaluated_states++;
            int succ_h = node.get_h() + cost;
            succ_node.open(succ_h);
            open_list.insert(succ_h, succ_node.get_state_buffer());
        }
    }

    return IN_PROGRESS;
}

SearchNode Solver::fetch_next_node(bool &complete) {
    for (;;) {
        if (open_list.empty()) {
            SearchNodeInfo node_info;
            SearchNode node(nullptr, node_info);
            complete = true;
            return node;
        }

        State *state = open_list.remove_min();
        SearchNode node = search_space.get_node(state);

        if (!node.is_closed()) {
            node.close();
            assert(!node.is_dead_end());
            complete = false;
            return node;
        }
    }
}

void Solver::dump() { search_space.dump(); }

int Solver::get_cost(State &state) {
    SearchNode node = search_space.get_node(&state);
    return node.get_h();
}

int main(int argc, char** argv) {
    g_num_trucks = 1;

    /* gn will stay fixed: I don't expect to go up to more than 10
     * locations; of 45 possible edges, we'll have 15 = a 3rd then,
     * which seems generous for a roadmap. at -l < 10, it'll be even
     * more than a 3rd.
     */
    g_num_locations = 6;
    g_num_packages = 3;
    g_n = 1.5;
    g_m = 25;
    g_c = 1;
    g_seed = 1;
    g_encoding = 0;
    g_min_prob = 200;
    g_max_prob = 200;

    g_domain_file = "domain.pddl";
    g_problem_file = "problem.pddl";

    if (!process_command_line(argc, argv)) {
        usage();
        exit(1);
    }

    std::mt19937 rng(g_seed);
    create_random_graph(rng);
    select_initials_goals(rng);
    // Exchanging goal with initial_state for backward search
    compile_problem(g_p_goals, g_p_initials);
    vector<State> goals;
    for (int i = 0; i < g_num_locations; ++i) {
        goals.emplace_back(i);
    }
    int all_delivered = 0;
    for (int g_mask : g_masks) {
        all_delivered = all_delivered | g_mask;
    }
    State initial_state(all_delivered, 0, g_t_initials[0]);
    Solver solver;
    solver.solve(goals);
    // dump_problem();
    int initial_fuel = solver.get_cost(initial_state);
    // output_pddl_file(initial_fuel * g_c);

    initial_fuel += 2 * g_num_packages;
    cout << initial_fuel << endl;

    FILE *dFile;
    if (fopen_s(&dFile, g_domain_file.c_str(), "w") != 0) exit(1);
    output_pddl_domain(dFile);
    fclose(dFile);

    FILE *pFile;
    if (fopen_s(&pFile, g_problem_file.c_str(), "w") != 0) exit(1);
    output_pddl_problem(pFile, initial_fuel);
    fclose(pFile);

    return 0;
}
