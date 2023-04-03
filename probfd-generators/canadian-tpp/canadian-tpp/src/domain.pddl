(define (domain dom--tpp-m2-g1-s0)
(:requirements :typing :probabilistic-effects)
(:types
    place - domain
    depot market - place 
    locatable - domain
    truck goods - locatable
    road - object
)

(:predicates
    (at ?t - truck ?p - place)
    (on-sale ?g - goods ?m - market)
    (available ?g - goods ?m - market)
    (loaded ?g - goods ?t - truck)
    (stored ?g - goods)
    (road_isunknown ?r - road) (road_isblocked ?r - road) (road_isfree ?r - road))

(:functions (total-cost) (price ?g - goods ?m - market))

(:constants
    depot0 - depot
    market1 market2 - market
    road0 road1 road2 - road
)

(:action buy
    :parameters (?t - truck ?g - goods ?m - market)
    :precondition (and (on-sale ?g ?m))
    :effect (and (increase (total-cost) (price ?g ?m)) (not (on-sale ?g ?m)) (available ?g ?m)))

(:action load
    :parameters (?g - goods ?t - truck ?m - market)
    :precondition (and (available ?g ?m) (at ?t ?m))
    :effect (and (increase (total-cost) 1) (loaded ?g ?t) (not (available ?g ?m))))

(:action unload
    :parameters (?t - truck ?g - goods ?d - depot)
    :precondition (and (loaded ?g ?t) (at ?t ?d))
    :effect (and (increase (total-cost) 1) (stored ?g) (not (loaded ?g ?t))))

(:action try-drive-m0-m1
    :parameters (?t - truck)
    :precondition (and (road_isunknown road0) (at ?t depot0))
    :effect (and (increase (total-cost) 10) (not (road_isunknown road0)) (probabilistic
    200/1000 (and (road_isblocked road0))
    800/1000 (and (road_isfree road0) (not (at ?t depot0)) (at ?t market1)))))

(:action drive-m0-m1
    :parameters (?t - truck)
    :precondition (and (road_isfree road0) (at ?t depot0))
    :effect (and (increase (total-cost) 10) (not (at ?t depot0)) (at ?t market1)))

(:action try-drive-m1-m0
    :parameters (?t - truck)
    :precondition (and (road_isunknown road0) (at ?t market1))
    :effect (and (increase (total-cost) 10) (not (road_isunknown road0)) (probabilistic
    200/1000 (and (road_isblocked road0))
    800/1000 (and (road_isfree road0) (not (at ?t market1)) (at ?t depot0)))))

(:action drive-m1-m0
    :parameters (?t - truck)
    :precondition (and (road_isfree road0) (at ?t market1))
    :effect (and (increase (total-cost) 10) (not (at ?t market1)) (at ?t depot0)))

(:action try-drive-m0-m2
    :parameters (?t - truck)
    :precondition (and (road_isunknown road1) (at ?t depot0))
    :effect (and (increase (total-cost) 7) (not (road_isunknown road1)) (probabilistic
    200/1000 (and (road_isblocked road1))
    800/1000 (and (road_isfree road1) (not (at ?t depot0)) (at ?t market2)))))

(:action drive-m0-m2
    :parameters (?t - truck)
    :precondition (and (road_isfree road1) (at ?t depot0))
    :effect (and (increase (total-cost) 7) (not (at ?t depot0)) (at ?t market2)))

(:action try-drive-m2-m0
    :parameters (?t - truck)
    :precondition (and (road_isunknown road1) (at ?t market2))
    :effect (and (increase (total-cost) 7) (not (road_isunknown road1)) (probabilistic
    200/1000 (and (road_isblocked road1))
    800/1000 (and (road_isfree road1) (not (at ?t market2)) (at ?t depot0)))))

(:action drive-m2-m0
    :parameters (?t - truck)
    :precondition (and (road_isfree road1) (at ?t market2))
    :effect (and (increase (total-cost) 7) (not (at ?t market2)) (at ?t depot0)))

(:action try-drive-m1-m2
    :parameters (?t - truck)
    :precondition (and (road_isunknown road2) (at ?t market1))
    :effect (and (increase (total-cost) 8) (not (road_isunknown road2)) (probabilistic
    200/1000 (and (road_isblocked road2))
    800/1000 (and (road_isfree road2) (not (at ?t market1)) (at ?t market2)))))

(:action drive-m1-m2
    :parameters (?t - truck)
    :precondition (and (road_isfree road2) (at ?t market1))
    :effect (and (increase (total-cost) 8) (not (at ?t market1)) (at ?t market2)))

(:action try-drive-m2-m1
    :parameters (?t - truck)
    :precondition (and (road_isunknown road2) (at ?t market2))
    :effect (and (increase (total-cost) 8) (not (road_isunknown road2)) (probabilistic
    200/1000 (and (road_isblocked road2))
    800/1000 (and (road_isfree road2) (not (at ?t market2)) (at ?t market1)))))

(:action drive-m2-m1
    :parameters (?t - truck)
    :precondition (and (road_isfree road2) (at ?t market2))
    :effect (and (increase (total-cost) 8) (not (at ?t market2)) (at ?t market1)))

)
