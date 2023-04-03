
/* Created by Robert Givan and Sungwook Yoon */
/* Modified by Olivier Buffet for the purpose of IPC-2008 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#define MAX_PREDICATES 10
#define MAX_ARITY 5

int gnum_classes = 2;
int gnum_units = 2;
int gnum_plan_length = 1000;
int gnum_prob_c0 = 3;

int gnum_packets;

char gproblem_name[256];

void print_domain() {
  int i, j;
  int cur_prob;

  fprintf(stdout, "(define (domain %s-dom)\n", gproblem_name);
  fprintf(stdout, " (:requirements :probabilistic-effects "
                  ":negative-preconditions :typing)\n");
  fprintf(stdout, " (:types class packet timestep phase)\n");

  /* constants printing */
  fprintf(stdout, " (:constants \n");
  fprintf(stdout, "    ");
  for (i = 0; i < gnum_classes; i++) {
    fprintf(stdout, "%c%d ", 'C', i);
  }
  fprintf(stdout, "- class\n");
  fprintf(stdout, "    ");
  for (i = 0; i < gnum_units + 1; i++) {
    fprintf(stdout, "%c%d ", 'U', i);
  }
  fprintf(stdout, "- timestep\n");
  fprintf(stdout, "    ");
  for (i = 0; i < gnum_packets + 1; i++) {
    fprintf(stdout, "%c%d ", 'P', i);
  }
  fprintf(stdout, "- packet\n");
  fprintf(stdout, "    Arrivals-and-updating Cleanup-and-service - phase\n");
  fprintf(stdout, " )\n");

  /* predciates definition printing */
  fprintf(stdout, " (:predicates\n");
  fprintf(stdout, "   (current-phase ?s - phase)\n");
  fprintf(stdout, "   (packet-class ?p - packet ?c - class)\n");
  fprintf(stdout, "   (time-to-live ?p - packet ?t - timestep)\n");
  fprintf(stdout, "   (available ?p - packet)\n");
  fprintf(stdout, "   (current-timestep ?t - timestep)\n");
  fprintf(stdout, "   (next-timestep ?t0 ?t1 - timestep)\n");
  fprintf(stdout, "   (need-to-process-arrivals ?c - class)\n");
  fprintf(stdout, "   (served ?c - class)\n");
  fprintf(stdout, "   (alive)\n");
  fprintf(stdout, " )\n");

  /* action definition printing, changes with parameters */
  fprintf(stdout, " (:action process-arrivals-C0\n");
  fprintf(stdout, "  :parameters (?arriving-packet - packet ?t - timestep)\n");
  fprintf(stdout, "  :precondition (and\n");
  fprintf(stdout,
          "                    (current-phase Arrivals-and-updating)\n");
  fprintf(stdout, "                    (available ?arriving-packet)\n");
  fprintf(stdout, "                    (need-to-process-arrivals C0)\n");
  fprintf(stdout, "                    (current-timestep ?t)\n");
  fprintf(stdout, "                )\n");
  fprintf(stdout, "  :effect (and\n");
  fprintf(stdout, "              (not (need-to-process-arrivals C0))\n");
  fprintf(stdout, "              (probabilistic %d/1000\n", gnum_prob_c0);
  fprintf(
      stdout,
      "                            (and (not (available ?arriving-packet))\n");
  fprintf(
      stdout,
      "                                 (packet-class ?arriving-packet C0)\n");
  fprintf(
      stdout,
      "                                 (time-to-live ?arriving-packet ?t)\n");
  fprintf(stdout, "                            )\n");
  fprintf(stdout, "              )\n");
  fprintf(stdout, "              (increase (total-cost) 1)\n");
  fprintf(stdout, "          )\n");
  fprintf(stdout, " )\n");

  if (gnum_classes != 1) {
    fprintf(stdout, " (:action process-arrivals\n");
    fprintf(stdout, "  :parameters (?arriving-packet - packet ?c - class)\n");
    fprintf(stdout, "  :precondition (and\n");
    fprintf(stdout, "                    (not (= ?c C0))\n");
    fprintf(stdout,
            "                    (current-phase Arrivals-and-updating)\n");
    fprintf(stdout, "                    (available ?arriving-packet)\n");
    fprintf(stdout, "                    (need-to-process-arrivals ?c))\n");
    fprintf(stdout, "  :effect (and\n");
    fprintf(stdout, "             (not (need-to-process-arrivals ?c))\n");

    if (gnum_classes > 2) {
      fprintf(stdout, "             (probabilistic 110/%d\n",
              100 * (gnum_classes - 1));
      fprintf(stdout, "                              (and (not (available "
                      "?arriving-packet))\n");
      fprintf(stdout, "                                   (packet-class "
                      "?arriving-packet ?c)\n");
      fprintf(stdout, "                                   (time-to-live "
                      "?arriving-packet ?t)\n");
      fprintf(stdout, "                              )\n");
      fprintf(stdout, "             )\n");
    } else if (gnum_classes == 2) {
      fprintf(stdout, "             (not (available ?arriving-packet))\n");
      fprintf(stdout, "             (packet-class ?arriving-packet ?c)\n");
      fprintf(stdout, "             (time-to-live ?arriving-packet ?t)\n");
    }
    fprintf(stdout, "             (increase (total-cost) 1)\n");
    fprintf(stdout, "          )\n");
    fprintf(stdout, " )\n");
  }

  fprintf(stdout, " (:action time-update\n");
  fprintf(stdout, " :parameters (?t0 ?t1 - timestep)\n");
  fprintf(stdout, " :precondition (and\n");
  fprintf(stdout, "                   (current-phase Arrivals-and-updating)\n");
  fprintf(stdout, "                   (current-timestep ?t0)\n");
  fprintf(stdout, "                   (next-timestep ?t0 ?t1)\n");
  for (i = 0; i < gnum_classes; i++) {
    fprintf(stdout, "                   (not (need-to-process-arrivals C%d))\n",
            i);
  }
  fprintf(stdout, "               )\n");
  fprintf(stdout, " :effect (and \n");
  fprintf(stdout, "            (not (current-phase Arrivals-and-updating))\n");
  fprintf(stdout, "            (current-phase Cleanup-and-service)\n");
  fprintf(stdout, "            (not (current-timestep ?t0))\n");
  fprintf(stdout, "            (current-timestep ?t1)\n");
  fprintf(stdout, "            (increase (total-cost) 1)\n");
  fprintf(stdout, "         )\n");
  fprintf(stdout, " )\n");

  cur_prob = 1;

  for (i = 0; i != gnum_classes; ++i) {
    fprintf(stdout, " (:action reclaim-packet-C%d\n", i);
    fprintf(stdout, "  :parameters (?p - packet ?t - timestep)\n");
    fprintf(stdout, "  :precondition (and\n");
    fprintf(stdout,
            "                    (current-phase Cleanup-and-service)\n");
    fprintf(stdout, "                    (packet-class ?p C%d)\n", i);
    fprintf(stdout, "                    (time-to-live ?p ?t)\n");
    fprintf(stdout, "                )\n");
    fprintf(stdout, "  :effect (and\n");
    fprintf(stdout, "              (not (time-to-live ?p ?t))\n");
    fprintf(stdout, "              (not (packet-class ?p C%d))\n", i);
    fprintf(stdout, "              (available ?p)\n");
    if (i == 0) {
      fprintf(stdout, "              (probabilistic 7/10 (not (alive)))\n");
    } else {
      fprintf(stdout, "              (probabilistic %d/200 (not (alive)))\n",
              (cur_prob > 10) ? 10 : cur_prob);
      cur_prob = cur_prob * 2;
    }
    fprintf(stdout, "              (increase (total-cost) 1)\n");
    fprintf(stdout, "          )\n");
    fprintf(stdout, " )\n");
  }

  fprintf(stdout, " (:action packet-serve\n");
  fprintf(stdout, "  :parameters (?p - packet ?c - class ?t - timestep)\n");
  fprintf(stdout, "  :precondition (and\n");
  fprintf(stdout, "                    (current-phase Cleanup-and-service)\n");
  fprintf(stdout, "                    (packet-class ?p ?c)\n");
  fprintf(stdout, "                    (current-timestep ?t)\n");
  for (i = 0; i != gnum_packets; ++i) {
    fprintf(stdout, "                    (not (time-to-live P%d ?t))\n", i);
  }
  fprintf(stdout, "                )\n");
  fprintf(stdout, "  :effect (and\n");
  fprintf(
      stdout,
      "              (forall (?c1 - class) (need-to-process-arrivals ?c1))\n");
  fprintf(
      stdout,
      "              (forall (?u - timestep) (not (time-to-live ?p ?u)))\n");
  fprintf(stdout, "              (not (current-phase Cleanup-and-service))\n");
  fprintf(stdout, "              (current-phase Arrivals-and-updating)\n");
  fprintf(stdout, "              (served ?c)\n");
  fprintf(stdout, "              (not (packet-class ?p ?c))\n");
  fprintf(stdout, "              (available ?p)\n");
  fprintf(stdout, "              (increase (total-cost) 1)\n");
  fprintf(stdout, "          )\n");
  fprintf(stdout, " )\n");

  fprintf(stdout, " (:action serve-nothing\n");
  fprintf(stdout, "  :parameters (?t - timestep)\n");
  fprintf(stdout, "  :precondition (and\n");
  fprintf(stdout, "                    (current-phase Cleanup-and-service)\n");
  fprintf(stdout, "                    (current-timestep ?t)\n");
  for (i = 0; i != gnum_packets; ++i) {
    fprintf(stdout, "                    (not (time-to-live P%d ?t))\n", i);
  }
  fprintf(stdout, "                )\n");
  fprintf(stdout, "  :effect (and    \n");
  fprintf(
      stdout,
      "              (forall (?c1 - class) (need-to-process-arrivals ?c1))\n");
  fprintf(stdout, "              (not (current-phase Cleanup-and-service))\n");
  fprintf(stdout, "              (current-phase Arrivals-and-updating)\n");
  fprintf(stdout, "              (increase (total-cost) 1)\n");
  fprintf(stdout, "          )\n");
  fprintf(stdout, " )\n");
  fprintf(stdout, ")\n");
}

void print_problem() {
  int i, j;

  fprintf(stderr, "(define (problem %s)\n", gproblem_name);
  fprintf(stderr, "  (:domain %s-dom)\n", gproblem_name);
  fprintf(stderr, "  (:objects )\n");
  fprintf(stderr, "  (:init \n");
  fprintf(stderr, "         (alive)\n");
  fprintf(stderr, "         (current-phase Arrivals-and-updating)\n");
  fprintf(stderr, "         (current-timestep U0)\n");
  for (i = 0; i < gnum_classes; i++)
    fprintf(stderr, "         (need-to-process-arrivals C%d)\n", i);
  for (i = 0; i < gnum_packets; i++)
    fprintf(stderr, "         (available P%d)\n", i);
  for (i = 0; i < gnum_units + 1; i++) {
    fprintf(stderr, "         (next-timestep U%d U%d)\n", i,
            (i + 1) % (gnum_units + 1));
  }
  fprintf(stderr, "  )\n");

  fprintf(stderr, "  (:goal (and\n");
  fprintf(stderr, "      (alive)\n");
  for (i = 0; i < gnum_classes; i++) {
    fprintf(stderr, "      (served C%d)\n", i);
  }
  fprintf(stderr, "  ))\n");
  fprintf(stderr, "  (:metric minimize (total-cost))\n");
  fprintf(stderr, ")\n");
}

int process_command_line(int argc, char *argv[])
{
  char option;

  while (--argc && ++argv) {
    if (*argv[0] != '-' || strlen(*argv) != 2) {
      return 0;
    }
    option = *++argv[0];
    switch (option) {
    default:
      if (--argc && ++argv) {
        switch (option) {

        case 'c':
          sscanf(*argv, "%d", &gnum_classes);
          break;
        case 'u':
          sscanf(*argv, "%d", &gnum_units);
          break;
        case 'l':
          sscanf(*argv, "%d", &gnum_plan_length);
          break;
        case 'n':
          sscanf(*argv, "%s", gproblem_name);
          break;

        default:
          fprintf(stdout, "\nschedule: unknown option: %c entered\n\n", option);
          return 0;
        }
      } else {
        return 0;
      }
    }
  }

  return 1;
}

int main(int argc, char *argv[]) {
  /* randomize */
  srand((unsigned int)getpid());

  /* read in command arguments */
  if (!process_command_line(argc, argv)) {
    fprintf(stdout, "example: schedule -c 2 -u 2 -l 1000\n");
    exit(1);
  }

  if (gnum_plan_length < 15) {
    fprintf(stdout, "increase plan length to more than 15");
    exit(2);
  }

  gnum_packets = gnum_classes + gnum_classes * gnum_units;

  gnum_prob_c0 =
      (int)((float)1000 *
            ((float)1 / (((float)(gnum_plan_length - 5 * (gnum_classes - 1))) /
                         (float)(gnum_classes + 2))));

  print_domain();
  /*create_a_problem();*/
  print_problem();
}
