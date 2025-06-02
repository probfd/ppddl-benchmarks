
(define (domain pacman)
    (:requirements :strips :typing :negative-preconditions :action-costs :probabilistic-effects)

    (:types location agent direction num - object
            pacmanagent ghost - agent)
            
    (:predicates
        (has-point ?x - location)
        (at ?a - agent ?x - location)
        (looking ?a - ghost ?d - direction)
        (turn ?a - agent)
        (turn_check_kill ?a - ghost) 
        (eaten ?x - num)
        (CONNECTED_PACMAN ?x ?y - location)
        (TURN_ORDER ?x ?y - agent)
        (NEXT_NUMBER ?x ?y - num)
        (WINNING_POINTS ?x - num)
        (CONNECTED_GHOST_25_25_25_25 ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction ?x3 - location ?d3 - direction ?x4 - location ?d4 - direction)
        (CONNECTED_GHOST_33_33_33 ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction ?x3 - location ?d3 - direction)
        (CONNECTED_GHOST_50_50 ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction)
        (CONNECTED_GHOST_100 ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction)
       )

    (:functions (total-cost) - number
                (killed-cost ?x - num) - number
    )

    (:action move-pacman
        :parameters (?a - pacmanagent ?old_loc ?new_loc - location ?next_agent - agent)
        :precondition (and
            (CONNECTED_PACMAN ?old_loc ?new_loc)
            (at ?a ?old_loc)
            (turn ?a)
            (TURN_ORDER ?a ?next_agent)
            (not (has-point ?new_loc))
        )
        :effect (and (increase (total-cost) 1)
            (not (at ?a ?old_loc)) (at ?a ?new_loc)
            (not (turn ?a))  (turn ?next_agent)
        )
    )
    
    (:action move-pacman-eat
        :parameters (?a - pacmanagent ?x ?y - location ?n - agent ?cur_points ?next_points - num)
        :precondition (and
            (CONNECTED_PACMAN ?x ?y)
            (at ?a ?x)
            (turn ?a)
            (TURN_ORDER ?a ?n)
            (eaten ?cur_points)
            (NEXT_NUMBER ?cur_points ?next_points)
            (has-point ?y)
        )
        :effect (and (increase (total-cost) 1)
            (not (at ?a ?x)) (at ?a ?y)
            (not (turn ?a))  (turn ?n)
            (not (eaten ?cur_points)) (eaten ?next_points)
            (not (has-point ?y))
        )
    )

    
(:action move-ghost-25_25_25_25
    :parameters (?a - ghost ?p - pacmanagent ?p_loc - location ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction ?x3 - location ?d3 - direction ?x4 - location ?d4 - direction)
    :precondition (and
        (CONNECTED_GHOST_25_25_25_25 ?a_loc ?a_dir ?x1 ?d1 ?x2 ?d2 ?x3 ?d3 ?x4 ?d4)
        (at ?a ?a_loc)
        (at ?p ?p_loc)
        (not (= ?a_loc ?p_loc))
        (looking ?a ?a_dir)
        (turn ?a)
    )
    :effect (and  
        (not (turn ?a)) (turn_check_kill ?a)
        (not (at ?a ?a_loc)) (not (looking ?a ?a_dir))
        (probabilistic 
            1/4 (and (at ?a ?x1) (looking ?a ?d1))
            1/4 (and (at ?a ?x2) (looking ?a ?d2))
            1/4 (and (at ?a ?x3) (looking ?a ?d3))
            1/4 (and (at ?a ?x4) (looking ?a ?d4))
        )
    )
)

    
(:action move-ghost-33_33_33
    :parameters (?a - ghost ?p - pacmanagent ?p_loc - location ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction ?x3 - location ?d3 - direction)
    :precondition (and
        (CONNECTED_GHOST_33_33_33 ?a_loc ?a_dir ?x1 ?d1 ?x2 ?d2 ?x3 ?d3)
        (at ?a ?a_loc)
        (at ?p ?p_loc)
        (not (= ?a_loc ?p_loc))
        (looking ?a ?a_dir)
        (turn ?a)
    )
    :effect (and  
        (not (turn ?a)) (turn_check_kill ?a)
        (not (at ?a ?a_loc)) (not (looking ?a ?a_dir))
        (probabilistic 
            1/3 (and (at ?a ?x1) (looking ?a ?d1))
            1/3 (and (at ?a ?x2) (looking ?a ?d2))
            1/3 (and (at ?a ?x3) (looking ?a ?d3))
        )
    )
)

    
(:action move-ghost-50_50
    :parameters (?a - ghost ?p - pacmanagent ?p_loc - location ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction ?x2 - location ?d2 - direction)
    :precondition (and
        (CONNECTED_GHOST_50_50 ?a_loc ?a_dir ?x1 ?d1 ?x2 ?d2)
        (at ?a ?a_loc)
        (at ?p ?p_loc)
        (not (= ?a_loc ?p_loc))
        (looking ?a ?a_dir)
        (turn ?a)
    )
    :effect (and  
        (not (turn ?a)) (turn_check_kill ?a)
        (not (at ?a ?a_loc)) (not (looking ?a ?a_dir))
        (probabilistic 
            1/2 (and (at ?a ?x1) (looking ?a ?d1))
            1/2 (and (at ?a ?x2) (looking ?a ?d2))
        )
    )
)

    
(:action move-ghost-100
    :parameters (?a - ghost ?p - pacmanagent ?p_loc - location ?a_loc - location ?a_dir - direction ?x1 - location ?d1 - direction)
    :precondition (and
        (CONNECTED_GHOST_100 ?a_loc ?a_dir ?x1 ?d1)
        (at ?a ?a_loc)
        (at ?p ?p_loc)
        (not (= ?a_loc ?p_loc))
        (looking ?a ?a_dir)
        (turn ?a)
    )
    :effect (and  
        (not (turn ?a)) (turn_check_kill ?a)
        (not (at ?a ?a_loc)) (not (looking ?a ?a_dir))
        (and (at ?a ?x1) (looking ?a ?d1))
    )
)


    (:action kill-pacman
        :parameters (?a - ghost ?p - pacmanagent ?x - location ?curr_points ?win - num)
        :precondition (and
            (at ?a ?x)
            (at ?p ?x)
            (eaten ?curr_points)
            (WINNING_POINTS ?win)
            (not (WINNING_POINTS ?curr_points))
        )
        :effect (and (increase (total-cost) (killed-cost ?curr_points))
                     (not (eaten ?curr_points)) (eaten ?win)
        )
    )

    (:action pass-turn
        :parameters (?a - ghost ?p - pacmanagent ?x ?y - location ?n - agent)
        :precondition (and
            (at ?a ?x)
            (not (= ?x ?y))
            (at ?p ?y)
            (turn_check_kill ?a)
            (TURN_ORDER ?a ?n)
        )
        :effect (and 
            (not (turn_check_kill ?a)) (turn ?n)
        )
    )
)
    