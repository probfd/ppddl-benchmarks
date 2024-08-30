#include <cmath>
#include <iostream>
#include <fstream>
#include <cerrno>
#include <cstdio>
#include <vector>

#include "getopt.h"
#include "random.h"

using namespace std;

/* Program options. */
static constexpr char OPTION_STRING[] = "x:y:h:v:u:s:?";

/* Displays help. */
static void display_help() {
    std::cout << "usage: generate-RTW [options]" << std::endl
              << "options:" << std::endl
              << "  -x x\t"
              << "width of the rectangle world" << std::endl
              << "  -y y\t"
              << "height of the rectangle world" << std::endl
              << "  -h h\t"
              << "number of horizontal lines in the rectangle world" << std::endl
              << "  -v v\t"
              << "number of vertical lines in the rectangle world" << std::endl
              << "  -u u\t"
              << "number of unsafe points in the rectangle world" << std::endl
              << "  -s s\t"
              << "random number generator seed (if not using time)" << std::endl
              << "  -?\t\t"
              << "display this help and exit" << std::endl
              << endl
              << endl
              << "Report bugs to < ... >." << endl;
}

int main(int argc, char **argv) {
    int x = 0;
    int y = 0;
    int h = 0;
    int v = 0;
    int u = -1;
    unsigned int seed = 42;

    try {
        /*
         * Get command line options.
         */
        for (;;) {
            int c = getopt(argc, argv, OPTION_STRING);
            if (c == -1) {
                break;
            }
            switch (c) {
                case 'x':
                    x = atoi(optarg);
                    break;
                case 'y':
                    y = atoi(optarg);
                    break;
                case 'h':
                    h = atoi(optarg);
                    break;
                case 'v':
                    v = atoi(optarg);
                    break;
                case 'u':
                    u = atoi(optarg);
                    break;
                case 's':
                    seed = atoi(optarg);
                    break;
                case '?':
                    display_help();
                    return 0;
                case ':':
                default:
                    cerr << "Illegal option. Try `generate-RTW -?' for more information."
                         << endl;
                    return -1;
            }
        }

        std::mt19937 rng(seed);

        if ((x < 1) || (y < 1) ||
            (h < 1) || (v < 1) ||
            (u < 0)) {
            cerr << "You need to specify x, y, h, v (all greater or equal to 1) and u (greater than 0)." << endl;
            return -1;
        }

        if (optind < argc) {
            cerr << "There seems to be too many \"free\" arguments..." << endl;
            return -1;
        }


        cout << "(define (problem rect"
             << "-" << x
             << "-" << y
             << "-" << h
             << "-" << v
             << "-" << seed
             << ")" << endl
             << "  (:domain rectangle-world)" << endl;

        /**
         * create "numbers" from 0 to max(x,y)-1
         */
        cout << "  (:objects ";
        for (int i = 0; i < max(x, y); i++)
            cout << "n" << i << " ";
        cout << "- int)" << endl;

        /**
         * start inits with
         *initial position: (n0,n0)
         */
        cout << "  (:init" << endl
             << "      (xpos n0)" << endl
             << "      (ypos n0)" << endl;

        /**
         * define the "next" property on numbers
         */
        for (int i = 0; i < max(x, y) - 1; i++)
            cout << "      (next n" << i << " n" << i + 1 << ")" << endl;


        bool *safeTab = (bool *) malloc(x * y * sizeof(bool));

        /**
         * add safe rows and columns
         */

        for (int i = 0; i < x; i++) safeTab[i] = false;
        for (int i = 0; i < h; i++) safeTab[random_int(rng, x - 1)] = true;
        for (int i = 0; i < x; i++)
            if (safeTab[i])
                cout << "      (safeX n" << i << ")" << endl;

        for (int i = 0; i < y; i++) safeTab[i] = false;
        for (int i = 0; i < v; i++) safeTab[random_int(rng, y - 1)] = true;
        for (int i = 0; i < y; i++)
            if (safeTab[i])
                cout << "      (safeY n" << i << ")" << endl;

        /**
         * add unsafe points
         */

        for (int i = 0; i < x; i++)
            for (int j = 0; j < y; j++)
                safeTab[i + j * x] = false;

        for (int i = 0; i < u; i++)
            safeTab[(random_int(rng, x - 1)) + (random_int(rng, y - 1)) * x] = true;

        for (int i = 0; i < x; i++)
            for (int j = 0; j < y; j++)
                if (safeTab[i + j * x])
                    cout << "      (unsafe n" << i << " n" << j << ")" << endl;

        free(safeTab);

        /**
         * end inits
         */
        cout << "  )" << endl;

        /**
         * define goal and metric
         */
        cout << "  (:goal (and (not (dead)) (xpos n" << x - 1 << ") (ypos n" << y - 1 << ")))" << endl
             << "  (:metric minimize (total-cost))" << endl
             << ")" << endl;


    } catch (const exception &e) {
        cerr << endl << "generate-RTW: " << e.what() << endl;
        return 1;
    } catch (...) {
        cerr << "generate-RTW: fatal error" << endl;
        return -1;
    }


    return 0;
}
