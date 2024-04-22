; Canadian Transport sequential-1cities-5nodes-260size-5degree-260mindistance-1trucks-3packages-15535seed

(define (problem canadian-transport-sequential-1cities-5nodes-260size-5degree-260mindistance-1trucks-3packages-15535seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  truck-1 - vehicle
  package-1 - package
  package-2 - package
  package-3 - package
  capacity-0 - capacity-number
  capacity-1 - capacity-number
  capacity-2 - capacity-number
  capacity-3 - capacity-number
  capacity-4 - capacity-number
 )
 (:init
  (= (total-cost) 0)
  (plow)
  (capacity-predecessor capacity-0 capacity-1)
  (capacity-predecessor capacity-1 capacity-2)
  (capacity-predecessor capacity-2 capacity-3)
  (capacity-predecessor capacity-3 capacity-4)
  ; 275,433 -> 309,53
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 39)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 260)
  ; 309,53 -> 275,433
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 39)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 260)
  ; 275,433 -> 16,524
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 28)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 260)
  ; 16,524 -> 275,433
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 28)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 260)
  ; 275,433 -> 583,574
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 34)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 260)
  ; 583,574 -> 275,433
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 34)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 260)
  ; 538,205 -> 309,53
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 28)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 260)
  ; 309,53 -> 538,205
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 28)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 260)
  ; 538,205 -> 583,574
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 38)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 260)
  ; 583,574 -> 538,205
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 38)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 260)
  ; 538,205 -> 275,433
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 35)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 260)
  ; 275,433 -> 538,205
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 35)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 260)
  (at truck-1 city-1-loc-5)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
