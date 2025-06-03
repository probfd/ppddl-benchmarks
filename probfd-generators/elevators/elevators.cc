#include <cstring>
#include <iostream>
#include <string>

#include "random.h"

void print_problem(std::ostream &os, std::mt19937 &rng, int n, int m, int nelev, int ncoin,
                   unsigned int seed, float prob) {
    os << "(define (problem elev_" << n << "_" << m << "_" << nelev << "_"
       << ncoin << "_" << seed << ")" << std::endl
       << "  (:domain elevators)" << std::endl;

    os << "  (:objects";
    for (int f = 2; f <= n; ++f)
        os << " f" << f;
    os << " - floor";
    for (int p = 2; p <= m; ++p)
        os << " p" << p;
    os << " - pos";
    for (int e = 1; e <= nelev; ++e)
        os << " e" << e;
    os << " - elevator";
    for (int c = 1; c <= ncoin; ++c)
        os << " c" << c;
    os << " - coin)" << std::endl;

    os << "  (:init (at f1 p1)";
    for (int f = 2; f <= n; ++f)
        os << " (dec_f f" << f << " f" << f - 1 << ")";
    for (int p = 2; p <= m; ++p)
        os << " (dec_p p" << p << " p" << p - 1 << ")";
    for (int e = 1; e <= nelev; ++e)
        os << " (shaft e" << e << " p" << 1 + random_int(rng, m - 1) << ") (in e" << e
           << " f" << 1 + random_int(rng, n - 1) << ")";
    for (int c = 1; c <= ncoin; ++c)
        os << " (coin-at c" << c << " f" << 1 + random_int(rng, n - 1) << " p"
           << 1 + random_int(rng, m - 1) << ")";
    for (int f = 2; f <= n; ++f) {
        for (int p = 2; p <= m; ++p)
            if (random_double(rng) < prob)
                os << " (gate f" << f << " p" << p << ")";
    }
    os << ")" << std::endl;

    os << "  (:goal (and";
    for (int c = 1; c <= ncoin; ++c)
        os << " (have c" << c << ")";
    os << "))" << std::endl;

    os << "  (:metric minimize (total-cost))" << std::endl;
    os << << ")" << std::endl;
}

int main(int argc, char **argv) {
    if (argc < 7 || !strcmp(argv[1], "-?")) {
        std::cerr << "usage: ./elevators <seed> <n> <m> <#elev> <#coins> <p>"
                  << std::endl;
        return 1;
    }

    unsigned int seed;
    int n;
    int m;
    int e;
    int c;
    float p;

    try {
        seed = std::stoi(argv[1]);
        n = std::stoi(argv[2]);
        m = std::stoi(argv[3]);
        e = std::stoi(argv[4]);
        c = std::stoi(argv[5]);
        p = std::stof(argv[6]);
    } catch (const std::exception &e) {
        std::cerr << e.what() << std::endl;
        return 1;
    }

    std::mt19937 rng(seed);

    print_problem(std::cout, rng, n, m, e, c, seed, p);
    return 0;
}
