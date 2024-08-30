#include <cstdio>
#include <iostream>
#include <vector>

#include "getopt.h"

using namespace std;

/* Displays help. */
static void display_help() {
  std::cout << "usage: generate-SnR [options]" << std::endl
            << "options:" << std::endl
            << "  -z z, --zones=z\t"
            << "number of zones" << std::endl
            << "  -?     --help\t\t"
            << "display this help and exit" << endl
            << endl
            << "Report bugs to < ... >." << endl;
}

int main(int argc, char **argv) {
  int z = 0;

  try {
    /*
     * Get command line options.
     */
      int option;

      while ((option = getopt(argc, argv, "z:h")) != -1)
          switch (option) {
              case 'z':
                  sscanf_s(optarg, "%d", &z);
                  break;
              case 'h':
                  display_help();
                  return 0;
              case '?':
              default:
                  cerr << "Try `generate-SnR -h' for more information."
                       << endl;
                  return -1;
          }

    if (z < 1) {
      cerr << "You need to specify z (greater or equal to 1)." << endl;
      return -1;
    }

    if (optind < argc) {
      cerr << "There seems to be too many \"free\" arguments..." << endl;
      return -1;
    }

    cout << ";; -*-lisp-*-" << endl
         << ";; Search & Rescue domain:" << endl
         << ";;" << endl
         << ";;   Florent Teichteil, 2008" << endl
         << ";;" << endl
         << ";; small modifications and problem generator:" << endl
         << ";;   Olivier Buffet, 2008" << endl
         << "" << endl
         << "(define (problem search-and-rescue-" << z << ")" << endl
         << "  (:domain search-and-rescue)" << endl;

    /**
     * create z zones
     */
    cout << "  (:objects ";
    for (int i = 1; i < z + 1; i++)
      cout << "z" << i << " ";
    cout << "- zone)" << endl;

    /**
     * init state
     */
    cout << "  (:init (at base) (on-ground) (human-alive))" << endl;

    /**
     * define goal and metric
     */
    cout << "  (:goal (human-rescued))" << endl
         << "  (:goal-reward 1)" << endl
         << "  (:metric maximize (reward))" << endl
         << ")" << endl;

  } catch (const exception &e) {
    cerr << endl << "generate-SnR: " << e.what() << endl;
    return 1;
  } catch (...) {
    cerr << "generate-SnR: fatal error" << endl;
    return -1;
  }

  return 0;
}
