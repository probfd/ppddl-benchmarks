#ifndef GLOBALS_H
#define GLOBALS_H

#include "successor_generator.h"

#include <cctype>
#include <iostream>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#include <random>

using namespace std;

static constexpr int NOT_CONNECTED = -1;

void usage();

bool process_command_line(int argc, char *argv[]);

void dump_problem();

void g_dump(int input);

void create_random_graph(std::mt19937& rng);

void compile_problem(vector<int> &initial_state, vector<int> &goal);

void select_initials_goals(std::mt19937& rng);

struct LocationInfo {
    int initials;
    int goals;

    LocationInfo() {
        initials = 0;
        goals = 0;
    }

    void dump() {
        cout << "initials: ";
        g_dump(initials);
        cout << "goals: ";
        g_dump(goals);
    }
};

void output_pddl_problem(FILE *f, int B);

void output_pddl_domain(FILE *f);

extern int g_encoding;
extern int g_num_trucks;
extern int g_num_edges;
extern int g_num_locations;
extern int g_num_packages;
extern float g_n; /* number of edges will be (int) (g_n * g_num_locations) */
extern int g_m;   /* random edge weights will be drawn from {1..g_m} */
extern float g_c;
extern int g_seed;
extern vector<vector<int>> g_graph;
extern vector<LocationInfo> g_loc_info;
extern vector<int> g_masks;
extern vector<int> g_p_initials;
extern vector<int> g_p_goals;
extern vector<int> g_t_initials;

extern int g_min_prob;
extern int g_max_prob;
extern vector<vector<int>> g_probs;

extern std::string g_domain_file;
extern std::string g_problem_file;

extern SuccessorGenerator g_successor_generator;

#endif
