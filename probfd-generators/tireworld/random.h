//
// Created by Thorsten on 30.08.2024.
//

#ifndef RANDOM_H
#define RANDOM_H

#ifndef SOLVER_RANDOM_H
#define SOLVER_RANDOM_H

#include <random>

extern int random_int(std::mt19937& rng, int upper_bound);
extern int random_int(std::mt19937& rng, int lower_bound, int upper_bound);
extern double random_double(std::mt19937& rng);

#endif //SOLVER_RANDOM_H


#endif // RANDOM_H
