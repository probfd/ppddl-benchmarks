; Canadian Transport sequential-1cities-4nodes-100size-4degree-100mindistance-1trucks-2packages-144seed

(define (problem canadian-transport-sequential-1cities-4nodes-100size-4degree-100mindistance-1trucks-2packages-144seed)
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
  ; 88,168 -> 26,29
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 16)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 26,29 -> 88,168
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 16)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 88,168 -> 197,172
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 11)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 100)
  ; 197,172 -> 88,168
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 11)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 100)
  ; 184,19 -> 197,172
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 16)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 100)
  ; 197,172 -> 184,19
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 16)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 100)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
