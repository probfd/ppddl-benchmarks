#include <iostream>
#include <vector>
#include <set>
#include <cassert>
#include <random>

#include "getopt.h"


static int random_int(std::mt19937& rng, int range) {
    /*
     * Microsoft's uniform_int_distribution implementation.
     */

    constexpr unsigned int uint_bits = sizeof(unsigned int) * 8;
    static_assert(uint_bits <= 32);

    using Uprod = std::conditional_t<uint_bits <= 16, uint32_t, uint64_t>;

    constexpr auto Calc_bits = [] {
        auto Bits_local = uint_bits;
        auto Bmask_local = static_cast<unsigned int>(-1);
        for (; std::mt19937::max() - std::mt19937::min() < Bmask_local;
             Bmask_local >>= 1) {
            --Bits_local;
        }

        return Bits_local;
    };

    constexpr size_t Bits = Calc_bits();
    constexpr unsigned int Bmask =
        static_cast<unsigned int>(-1) >> (uint_bits - Bits); // 2^Bits - 1

    auto Adjust = [](unsigned int Uval) noexcept {
        // convert signed ranges to unsigned ranges and vice versa
        constexpr unsigned int Adjuster =
            (static_cast<unsigned int>(-1) >> 1) + 1; // 2^(N-1)

        if (Uval < Adjuster) {
            return static_cast<unsigned int>(Uval + Adjuster);
        } else {
            return static_cast<unsigned int>(Uval - Adjuster);
        }
    };

    auto Get_bits = [&]() {
        // return a random value within [0, Bmask]
        for (;;) { // repeat until random value is in range
            const unsigned int Val = rng() - std::mt19937::min();

            if (Val <= Bmask) {
                return Val;
            }
        }
    };

    auto Get_all_bits = [&]() {
        unsigned int Ret = Get_bits();

        if constexpr (Bits < uint_bits) {
            for (unsigned int Num = Bits; Num < uint_bits;
                 Num += Bits) { // don't mask away any bits
                Ret <<= Bits;
                Ret |= Bits;
            }
        }

        return Ret;
    };

    auto do_it = [&](unsigned int Index) {
        auto Get_random_product = [&](unsigned int Index) {
            unsigned int Ret = Get_bits();
            static_assert(Bits >= uint_bits);
            /*{
                while (--Niter > 0) {
                    Ret <<= Bits;
                    Ret |= Get_bits();
                }
            }*/
            return Uprod{Ret} * Uprod{Index};
        };

        unsigned int Mask = Bmask;
        // unsigned int Niter = 1;

        if constexpr (Bits < uint_bits) {
            while (Mask < static_cast<unsigned int>(Index - 1)) {
                Mask <<= Bits;
                Mask |= Bmask;
                //        ++Niter;
            }
        }

        // x <- random integer in [0, 2^L)
        // m <- x * s
        auto Product = Get_random_product(Index /*, Niter*/);
        // l <- m mod 2^L
        auto Rem = static_cast<unsigned int>(Product) & Mask;

        if (Rem < Index) {
            // t <- (2^L - s) mod s
            const auto Threshold = (Mask - Index + 1) % Index;
            while (Rem < Threshold) {
                Product = Get_random_product(Index /*, Niter*/);
                Rem = static_cast<unsigned int>(Product) & Mask;
            }
        }

        unsigned int Generated_bits;
        if constexpr (Bits < uint_bits) {
            auto m = Mask;
            Generated_bits = 0;
            while (m != 0) {
                if (m & 1) ++Generated_bits;
                m >> 1;
            }
        } else {
            Generated_bits = uint_bits;
        }

        // m / 2^L
        return static_cast<unsigned int>(Product >> Generated_bits);
    };

    const unsigned int Umin = Adjust(0U);
    const unsigned int Umax = Adjust(static_cast<unsigned int>(range - 1));

    unsigned int Uret;

    if (Umax - Umin == static_cast<unsigned int>(-1)) {
        Uret = static_cast<unsigned int>(Get_all_bits());
    } else {
        Uret = do_it(Umax - Umin + 1U);
    }

    return static_cast<int>(Adjust(static_cast<unsigned int>(Uret + Umin)));
}


void
print_state( std::ostream &os, std::mt19937& rng, std::vector<int> &state, int blocks, bool init )
{
  std::set<int> nclear, blks;

  while( blks.size() < blocks ) {
    blks.insert( random_int(rng, static_cast<int>(state.size())) );
  }

  if( init ) os << " (emptyhand)";
  for( std::set<int>::const_iterator bi = blks.begin(); bi != blks.end(); ++bi ) {
    if( state[*bi] > 0 )  {
      os << " (on b" << 1+(*bi) << " b" << state[*bi] << ")";
      nclear.insert(state[*bi]);
    }
    else
      os << " (on-table b" << 1+(*bi) << ")";
  }

  if( init ) {
    for( int i = 1; i <= state.size(); ++i ) {
      if( nclear.find(i) == nclear.end() )
        os << " (clear b" << i << ")";
    }
    for( int i = 1; i <= state.size(); ++i ) {
      os << " (no-detonated b" << i << ")";
      os << " (no-destroyed b" << i << ")";
    }
    os << " (no-destroyed-table)";
  }
}

void
print_problem( std::ostream &os, std::mt19937& rng, const char *name, int size, int gblocks, std::vector<int> &init, std::vector<int> &goal )
{
  os << "(define (problem ex_bw_" << size << "_" << name << ")" << std::endl
     << "  (:domain exploding-blocksworld)" << std::endl
     << "  (:objects";
  for( int i = 0; i < size; ++i ) os << " b" << 1+i;
  os << " - block)" << std::endl;

  os << "  (:init";
  print_state( os, rng, init, size, true );
  os << ")" << std::endl
     << "  (:goal (and";
  print_state( os, rng, goal, gblocks, false );
  os << "  )" << std::endl << ")" << std::endl
     << "  (:goal-reward 1)" << std::endl
     << "  (:metric maximize (reward))" << std::endl
     << ")" << std::endl;

}

int
main( int argc, char **argv )
{
  int option;
  long seed;

  while ((option = getopt(argc, argv, "r:")) != -1)
    switch (option) {
      default: abort();
      case 'r':
        sscanf_s(optarg, "%ld", &seed);
        break;
    }

  if( argc == 1 ) {
    std::cout << "typical usage: ./ex-blocksworld <name-suffix> <blocks-in-goal> `./bwstates -s 2 -n <#-blocks> -r <seed>`" << std::endl;
    exit(-1);
  }

  const char *name = argv[1];
  --argc;
  ++argv;
  int gblocks = atoi(argv[1]);
  argv += 2;
  argc -= 2;

  int i, size;
  std::vector<std::vector<int> > states;
  while( argc > 0 ) {
    std::vector<int> state;
    size = atoi(*argv);
    for( i = 0, --argc, ++argv; i < size; ++i, --argc, ++argv )
      state.push_back(atoi(*argv));
    states.push_back(state);
  }
  assert( states.size() >= 2 );

  std::mt19937 rng(seed);
  print_problem( std::cout, rng, name, size, gblocks, states[0], states[1] );
  return(0);
}

