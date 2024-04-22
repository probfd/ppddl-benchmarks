; Canadian Transport sequential-1cities-4nodes-140size-4degree-140mindistance-1trucks-2packages-36069seed

(define (problem canadian-transport-sequential-1cities-4nodes-140size-4degree-140mindistance-1trucks-2packages-36069seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  truck-1 - vehicle
  package-1 - package
  package-2 - package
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
  ; 92,199 -> 136,15
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 19)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 140)
  ; 136,15 -> 92,199
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 19)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 140)
  ; 92,199 -> 201,290
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 15)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 140)
  ; 201,290 -> 92,199
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 15)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 140)
  ; 303,168 -> 201,290
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 16)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 140)
  ; 201,290 -> 303,168
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 16)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 140)
  ; 303,168 -> 92,199
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 22)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 140)
  ; 92,199 -> 303,168
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 22)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 140)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
