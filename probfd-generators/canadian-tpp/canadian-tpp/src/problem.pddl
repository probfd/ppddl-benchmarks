(define (problem tpp-m2-g1-s0)
(:domain dom--tpp-m2-g1-s0)
(:objects
		truck0 - truck
	goods0 - goods
)
(:init
	(= (total-cost) 0)
	(road_isunknown road0)
	(road_isunknown road1)
	(road_isunknown road2)
	(on-sale goods0 market2)
	(= (price goods0 market2 ) 16)
	(at truck0 depot0)
)
(:goal (and
	(stored goods0)
))
(:metric minimize (total-cost))
)
