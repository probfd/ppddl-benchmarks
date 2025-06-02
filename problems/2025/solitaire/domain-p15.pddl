
(define (domain lucky-solitaire)
(:requirements :probabilistic-effects :typing :negative-preconditions :strips)
(:types card color)
(:predicates
    (home ?card - card ?color - color)
    (on ?card0 - card ?color0 - color ?card1 - card ?color1 - color)
    (clear ?card - card ?color - color)
    (stock ?card - card ?color - color)
    (drawn ?card - card ?color - color)
    (IS-LESS ?c0 ?c1 - card)
    (NEXT ?c0 ?c1 - card)
)
(:constants
    card0 card1 card2 card3 card4 card5 card6 card7 card8 card9 - card
    color0 - color
)
(:action stock-to-home
    :parameters (?card ?home-card - card ?color - color)
    :precondition (and (stock ?card ?color) (not (drawn ?card ?color)) (home ?home-card ?color) (NEXT ?home-card ?card))
    :effect (and (drawn ?card ?color) (home ?card ?color) (not (home ?home-card ?color)) (increase (total-cost) 1))
)
(:action stock-to-card
    :parameters (?card - card ?color - color ?card0 - card ?color0 - color)
    :precondition (and (stock ?card ?color) (not (drawn ?card ?color)) (clear ?card0 ?color0) (IS-LESS ?card ?card0))
    :effect (and (drawn ?card ?color) (not (clear ?card0 ?color0)) (on ?card ?color ?card0 ?color0) (clear ?card ?color) (increase (total-cost) 1))
)
(:action move-to-home
    :parameters (?card ?home-card - card ?color - color ?card0 - card ?color0 - color)
    :precondition (and (on ?card ?color ?card0 ?color0) (clear ?card ?color) (home ?home-card ?color) (NEXT ?home-card ?card))
    :effect (and (home ?card ?color) (not (home ?home-card ?color)) (not (on ?card ?color ?card0 ?color0)) (clear ?card0 ?color0) (increase (total-cost) 1))
)
(:action move-to-card
    :parameters (?card - card ?color - color ?card0 - card ?color0 - color ?card1 - card ?color1 - color)
    :precondition (and (on ?card ?color ?card0 ?color0) (clear ?card1 ?color1) (IS-LESS ?card ?card1))
    :effect (and (not (on ?card ?color ?card0 ?color0)) (on ?card ?color ?card1 ?color1) (clear ?card0 ?color0) (not (clear ?card1 ?color1)) (increase (total-cost) 1))
)
(:action re-draw-free
    :parameters (?card - card ?color - color)
    :precondition (and (drawn ?card ?color) (stock ?card ?color))
    :effect (and
        (not (stock ?card ?color))
        (probabilistic
            1/10 (stock card0 color0)
            1/10 (stock card1 color0)
            1/10 (stock card2 color0)
            1/10 (stock card3 color0)
            1/10 (stock card4 color0)
            1/10 (stock card5 color0)
            1/10 (stock card6 color0)
            1/10 (stock card7 color0)
            1/10 (stock card8 color0)
            1/10 (stock card9 color0)
        )
        (increase (total-cost) 0)
    )
)
(:action re-draw
    :parameters (?card - card ?color - color)
    :precondition (and (not (drawn ?card ?color)) (stock ?card ?color))
    :effect (and
        (not (stock ?card ?color))
        (probabilistic
            1/10 (stock card0 color0)
            1/10 (stock card1 color0)
            1/10 (stock card2 color0)
            1/10 (stock card3 color0)
            1/10 (stock card4 color0)
            1/10 (stock card5 color0)
            1/10 (stock card6 color0)
            1/10 (stock card7 color0)
            1/10 (stock card8 color0)
            1/10 (stock card9 color0)
        )
        (increase (total-cost) 10)
    )
)
)
