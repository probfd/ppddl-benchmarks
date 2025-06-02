
(define (problem tetris-9-18-0-1734)
(:domain tetris)
(:objects
    hpos0 hpos1 hpos2 hpos3 hpos4 hpos5 hpos6 hpos7 hpos8 - Hposition
    vpos0 vpos1 vpos2 vpos3 vpos4 vpos5 vpos6 vpos7 vpos8 vpos9 vpos10 vpos11 vpos12 vpos13 vpos14 vpos15 vpos16 vpos17 - Vposition
    rnd0 rnd1 rnd2 rnd3 rnd4 - round
)
(:init
    (ABOVE vpos1 vpos0)
    (ABOVE vpos2 vpos1)
    (ABOVE vpos3 vpos2)
    (ABOVE vpos4 vpos3)
    (ABOVE vpos5 vpos4)
    (ABOVE vpos6 vpos5)
    (ABOVE vpos7 vpos6)
    (ABOVE vpos8 vpos7)
    (ABOVE vpos9 vpos8)
    (ABOVE vpos10 vpos9)
    (ABOVE vpos11 vpos10)
    (ABOVE vpos12 vpos11)
    (ABOVE vpos13 vpos12)
    (ABOVE vpos14 vpos13)
    (ABOVE vpos15 vpos14)
    (ABOVE vpos16 vpos15)
    (ABOVE vpos17 vpos16)
    (LEFT hpos0 hpos1)
    (LEFT hpos1 hpos2)
    (LEFT hpos2 hpos3)
    (LEFT hpos3 hpos4)
    (LEFT hpos4 hpos5)
    (LEFT hpos5 hpos6)
    (LEFT hpos6 hpos7)
    (LEFT hpos7 hpos8)
    (NEXT rnd0 rnd1)
    (NEXT rnd1 rnd2)
    (NEXT rnd2 rnd3)
    (NEXT rnd3 rnd4)
    
    (currentRound rnd0)
    (playerMoved)
)
(:goal (and
    (currentRound rnd4)
    (playerMoved)
))
(:metric minimize (total-cost))
)

