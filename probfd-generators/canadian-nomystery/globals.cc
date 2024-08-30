#include "globals.h"

#include "random.h"

void usage() {
    printf("\nusage:\n");
    printf("\nOPTIONS   DESCRIPTIONS\n\n");
    printf("-l <int>    number of locations (>= 2; preset: %d)\n",
           g_num_locations);
    // printf("-t <int>    number of trucks (>= 1; preset: %d)\n", gt);
    printf("-p <int>    number of packages (>= 1; preset: %d)\n\n",
           g_num_packages);
    printf("-n <float>  (int) (<-n> * <-l>) edges in location graph (>= 1; "
           "preset: %f)\n",
           g_n);
    printf("-m <int>    edge weights drawn from 1 .. <-m> (>= 1; preset: %d)\n\n",
           g_m);
    printf("-c <float>  constrainedness: (int) (<-c> * <optimalcost>) will be "
           "the initial fuel supply (>= 1; preset: %f)\n\n",
           g_c);
    printf("-s <int>    random seed (>= 1; preset: %d)\n", g_seed);
    printf(
            "-e < 0 | 1 > type of encoding (0 = hard; 1 = hard_cost; preset: %d)\n",
            g_encoding);
}

bool process_command_line(int argc, char *argv[]) {
    char option;
    while (--argc && ++argv) {
        std::string str = *argv;

        if (str == "--problem-file") {
            if (--argc && ++argv) {
                g_problem_file = *argv;
                continue;
            }

            return false;
        } else if (str == "--domain-file") {
            g_domain_file = *argv;
            if (--argc && ++argv) {
                g_domain_file = *argv;
                continue;
            }

            return false;
        }

        if (*argv[0] != '-' || strlen(*argv) != 2) {
            return false;
        }
        option = *++argv[0];

        if (--argc && ++argv) {
            switch (option) {
                case 'e':
                    sscanf_s(*argv, "%d", &g_encoding);
                    break;
                case 'l':
                    sscanf_s(*argv, "%d", &g_num_locations);
                    break;
                    /*case 't':
                     sscanf_s(*argv, "%d", &g_num_trucks);
                     break;*/
                case 'p':
                    sscanf_s(*argv, "%d", &g_num_packages);
                    break;
                case 'n':
                    sscanf_s(*argv, "%f", &g_n);
                    break;
                case 'm':
                    sscanf_s(*argv, "%d", &g_m);
                    break;
                case 'c':
                    sscanf_s(*argv, "%f", &g_c);
                    break;
                case 's':
                    sscanf_s(*argv, "%d", &g_seed);
                    break;
                case 'z':
                    sscanf_s(*argv, "%d", &g_min_prob);
                    break;
                case 'x':
                    sscanf_s(*argv, "%d", &g_max_prob);
                    break;
                default:
                    cout << endl
                         << endl
                         << "unknown option: " << option << " entered" << endl
                         << endl;
                    return false;
            }
        } else {
            return false;
        }

    }
    if (g_num_locations < 2 || g_num_trucks < 1 || g_num_packages < 1 ||
        g_n < 1 || g_m < 1 || g_seed < 1) {
        return false;
    }
    return true;
}

void create_random_graph(std::mt19937& rng) {
    /* first, create a spanning tree:
     * keep a set have (initially one random node x) and a set
     * havenot (initially all nodes except x); iteratively draw
     * one node x from have and one node y from havenot,
     * connect x and y, and move y from havenot to have.
     *
     * will insert exactly g_num_locations-1 edges. well whatever...
     * compute requested number of edges, count.
     */
    int num_edges = 0;
    g_graph.resize(g_num_locations);
    for (auto & i : g_graph) {
        i.resize(g_num_locations, NOT_CONNECTED);
    }

    g_num_edges = (int) (g_n * ((float) g_num_locations));

    vector<bool> have(g_num_locations, false);
    int rnd = random_int(rng, g_num_locations - 1);
    have[rnd] = true;

    for (;;) {
        for (int i = 0; i < g_num_locations; i++) {
            if (!have[i]) {
                goto skip;
            }
        }

        break;

        skip:;

        int x;
        int y;

        for (;;) {
            x = random_int(rng, g_num_locations - 1);
            if (have[x]) {
                break;
            }
        }

        for (;;) {
            y = random_int(rng, g_num_locations - 1);
            if (!have[y]) {
                break;
            }
        }

        have[y] = true;

        /* have to specify both directions, in this encoding.
         */
        int c = random_int(rng, 1, g_m);
        g_graph[x][y] = c;
        g_graph[y][x] = c;
        num_edges++;
    }
    
    /* now insert the requested nr of additional edges.
     */
    while (num_edges < g_num_edges) {
        int i;

        for (i = 0; i < g_num_locations - 1; i++) {
            int j;
            for (j = i + 1; j < g_num_locations; j++) {
                if (g_graph[i][j] == NOT_CONNECTED) {
                    break;
                }
            }
            if (j < g_num_locations) {
                break;
            }
        }

        if (i == g_num_locations - 1) {
            /* aready fully connected!
             */
            break;
        }

        int x;
        int y;

        for (;;) {
            x = random_int(rng, g_num_locations - 1);
            y = random_int(rng, g_num_locations - 1);
            if (x != y && g_graph[x][y] == NOT_CONNECTED) {
                break;
            }
        }

        int c = random_int(rng, 1, g_m);
        g_graph[x][y] = c;
        g_graph[y][x] = c;
        num_edges++;
    }

    g_probs.resize(g_num_locations);
    for (int i = 0; i < g_num_locations; i++) {
        g_probs[i].resize(g_num_locations, 0);
        for (int j = 0; j < g_num_locations; j++) {
            if (g_graph[i][j] != NOT_CONNECTED) {
                g_probs[i][j] = random_int(rng, g_min_prob, g_max_prob);
            }
        }
    }
}

void g_dump(int input) {
    // cout << "--- " << input << endl;
    if (input == 0) {
        cout << "--";
        return;
    }

    for (int i = 0; i < g_masks.size(); ++i) {
        if ((g_masks[i] & input) != 0) {
            // cout << (g_masks[i] & input) << endl;
            // cout << g_masks[i] << " = " << input << endl;
            cout << " p" << i;
        }
    }
}

void select_initials_goals(std::mt19937& rng) {
    for (int i = 0; i < g_num_trucks; i++) {
        // int r = random();
        // cout << "r: " << r << endl;
        g_t_initials.push_back(random_int(rng, g_num_locations - 1));
        // cout << "t: " << g_t_initials[0] << endl;
    }

    for (int i = 0; i < g_num_packages; i++) {
        g_p_initials.push_back(random_int(rng, g_num_locations - 1));
        for (;;) {
            int goal = random_int(rng, g_num_locations - 1);
            if (g_p_initials.back() != goal) {
                g_p_goals.push_back(goal);
                break;
            }
        }
    }
}

void dump_problem() {
    cout << "truck location: " << g_t_initials[0] << endl;
    for (int var = 0; var < g_p_initials.size(); ++var) {
        cout << " p" << var << " " << g_p_initials[var] << " -- " << g_p_goals[var];
    }
    cout << endl;
    cout << "graph: " << endl;
    for (auto& i : g_graph) {
        for (int j : i) {
            if (j == NOT_CONNECTED)
                cout << " -";
            else
                cout << " " << j;
        }
        cout << endl;
    }
    cout << endl;
}

void compile_problem(vector<int> &initial_state, vector<int> &goal) {
    g_masks.resize(g_num_packages, 0);
    int m = 1;
    for (int& g_mask : g_masks) {
        g_mask = m;
        m = m << 1;
    }
    /*for (int i = 0; i < g_masks.size(); ++i) {
     //cout << g_masks[i] << endl;
     g_dump(g_masks[i]);
     }*/
    int num_locations = static_cast<int>(g_graph.size());
    g_loc_info.resize(num_locations);

    for (int i = 0; i < initial_state.size(); ++i) {
        int loc = initial_state[i];
        g_loc_info[loc].initials = g_loc_info[loc].initials | g_masks[i];
    }

    for (int i = 0; i < goal.size(); ++i) {
        int loc = goal[i];
        g_loc_info[loc].goals = g_loc_info[loc].goals | g_masks[i];
    }
}

void print_try_driving(FILE *f, int r, int l0, int l1) {
    fprintf(f,
            "(:action try-driving-l%d-l%d\n"
            "    :precondition (and (at l%d) (road-status r%d unknown))\n"
            "    :effect (and (increase (total-cost) %d) (not (road-status r%d "
            "unknown))\n"
            "    (probabilistic\n"
            "            %d/1000 (and (road-status r%d blocked))\n"
            "            %d/1000 (and (road-status r%d clear) (at l%d) (not (at "
            "l%d)))))\n"
            ")\n",
            l0, l1, l0, r, g_graph[l0][l1], r, g_probs[l0][l1], r,
            1000 - g_probs[l0][l1], r, l1, l0);
}

void print_drive(FILE *f, int r, int l0, int l1) {
    fprintf(
            f,
            "(:action drive-l%d-l%d\n"
            "    :precondition (and (at l%d) (road-status r%d clear))\n"
            "    :effect (and (increase (total-cost) %d) (at l%d) (not (at l%d)))\n"
            ")\n",
            l0, l1, l0, r, g_graph[l0][l1], l1, l0);
}

void output_pddl_domain(FILE *f) {
    fprintf(f,
            "(define (domain "
            "canadian-transport-l%d-e%d-t%d-p%d--minP%d--maxP%d--s%d)\n",
            g_num_locations, g_num_edges, g_num_trucks, g_num_packages,
            g_min_prob, g_max_prob, g_seed);
    fprintf(f, "(:requirements :typing :probabilistic-effects)\n");
    fprintf(f, "(:types location package road status)\n");
    fprintf(f, "(:constants\n    ");
    for (int i = 0; i < g_num_locations; i++) {
        fprintf(f, "l%d ", i);
    }
    fprintf(f, "- location\n    ");
    for (int i = 0; i < g_num_packages; i++) {
        fprintf(f, "p%d ", i);
    }
    fprintf(f, "- package\n    ");
    for (int i = 0; i < g_num_edges; i++) {
        fprintf(f, "r%d ", i);
    }
    fprintf(f, "- road\n    ");
    fprintf(f, "unknown clear blocked - status)\n");
    fprintf(f,
            "(:predicates (at ?l - location) (p-at ?p - package ?l - location) "
            "(road-status ?r - road ?s - status) (trunk ?p - package))\n");
    fprintf(f, "(:functions (total-cost))\n");
    fprintf(f, "(:action load\n"
               "    :parameters (?p - package ?l - location)\n"
               "    :precondition (and (at ?l) (p-at ?p ?l))\n"
               "    :effect (and (increase (total-cost) 1) (trunk ?p) (not (p-at "
               "?p ?l)))\n"
               ")\n");
    fprintf(f, "(:action unload\n"
               "    :parameters (?p - package ?l - location)\n"
               "    :precondition (and (at ?l) (trunk ?p))\n"
               "    :effect (and (increase (total-cost) 1) (not (trunk ?p)) "
               "(p-at ?p ?l))\n"
               ")\n");
    int r = 0;
    for (int i = 0; i < g_num_locations; i++) {
        for (int j = i + 1; j < g_num_locations; j++) {
            if (g_graph[i][j] != NOT_CONNECTED) {
                print_try_driving(f, r, i, j);
                print_drive(f, r, i, j);
                print_try_driving(f, r, j, i);
                print_drive(f, r, j, i);
                r++;
            }
        }
    }
    fprintf(f, ")\n");
}

void output_pddl_problem(FILE *f, int) {
    fprintf(f,
            "(define (problem "
            "canadian-transport-l%d-e%d-t%d-p%d--minP%d--maxP%d--s%d)\n",
            g_num_locations, g_num_edges, g_num_trucks, g_num_packages,
            g_min_prob, g_max_prob, g_seed);
    fprintf(f,
            "(:domain canadian-transport-l%d-e%d-t%d-p%d--minP%d--maxP%d--s%d)\n",
            g_num_locations, g_num_edges, g_num_trucks, g_num_packages,
            g_min_prob, g_max_prob, g_seed);
    fprintf(f, "(:init (at l%d)", g_t_initials[0]);
    for (int i = 0; i < g_num_packages; i++) {
        fprintf(f, " (p-at p%d l%d)", i, g_p_initials[i]);
    }
    for (int i = 0; i < g_num_edges; i++) {
        fprintf(f, " (road-status r%d unknown)", i);
    }
    fprintf(f, ")\n");
    fprintf(f, "(:goal (and");
    for (int i = 0; i < g_num_packages; i++) {
        fprintf(f, " (p-at p%d l%d)", i, g_p_goals[i]);
    }
    fprintf(f, "))\n");
    fprintf(f, "(:metric minimize (total-cost))\n");
    fprintf(f, ")\n");
}

int g_num_packages;
int g_num_locations;
int g_num_edges;
int g_num_trucks;

int g_encoding;
int g_m;
float g_n;
float g_c;
int g_seed;

int g_min_prob;
int g_max_prob;

vector<int> g_p_initials;
vector<int> g_p_goals;
vector<int> g_t_initials;

vector<vector<int>> g_graph;
vector<LocationInfo> g_loc_info;
vector<int> g_masks;
SuccessorGenerator g_successor_generator;

vector<vector<int>> g_probs;

std::string g_domain_file;
std::string g_problem_file;
