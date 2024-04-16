; Canadian Transport sequential-3cities-2nodes-100size-2degree-100mindistance-3trucks-3packages-2024seed

(define (problem canadian-transport-sequential-3cities-2nodes-100size-2degree-100mindistance-3trucks-3packages-2024seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-3-loc-1 - location
  city-3-loc-2 - location
  truck-1 - vehicle
  truck-2 - vehicle
  truck-3 - vehicle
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
  ; 54,133 -> 72,29
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 11)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 100)
  ; 72,29 -> 54,133
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 11)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 100)
  ; 2,49 -> 65,130
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 11)
  (= (plow-cost city-2-loc-2 city-2-loc-1) 100)
  ; 65,130 -> 2,49
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 11)
  (= (plow-cost city-2-loc-1 city-2-loc-2) 100)
  ; 13,121 -> 101,67
  (road_unknown city-3-loc-2 city-3-loc-1)
  (= (road-length city-3-loc-2 city-3-loc-1) 11)
  (= (plow-cost city-3-loc-2 city-3-loc-1) 100)
  ; 101,67 -> 13,121
  (road_unknown city-3-loc-1 city-3-loc-2)
  (= (road-length city-3-loc-1 city-3-loc-2) 11)
  (= (plow-cost city-3-loc-1 city-3-loc-2) 100)
  (road_unknown city-1-loc-2 city-2-loc-2)
  (= (road-length city-1-loc-2 city-2-loc-2) 18)
  (= (plow-cost city-1-loc-2 city-2-loc-2) 100)
  (road_unknown city-2-loc-2 city-1-loc-2)
  (= (road-length city-2-loc-2 city-1-loc-2) 18)
  (= (plow-cost city-2-loc-2 city-1-loc-2) 100)
  (road_unknown city-1-loc-2 city-3-loc-2)
  (= (road-length city-1-loc-2 city-3-loc-2) 16)
  (= (plow-cost city-1-loc-2 city-3-loc-2) 100)
  (road_unknown city-3-loc-2 city-1-loc-2)
  (= (road-length city-3-loc-2 city-1-loc-2) 16)
  (= (plow-cost city-3-loc-2 city-1-loc-2) 100)
  (road_unknown city-2-loc-1 city-3-loc-2)
  (= (road-length city-2-loc-1 city-3-loc-2) 15)
  (= (plow-cost city-2-loc-1 city-3-loc-2) 100)
  (road_unknown city-3-loc-2 city-2-loc-1)
  (= (road-length city-3-loc-2 city-2-loc-1) 15)
  (= (plow-cost city-3-loc-2 city-2-loc-1) 100)
  (at truck-1 city-3-loc-1)
  (capacity truck-1 capacity-4)
  (at truck-2 city-3-loc-1)
  (capacity truck-2 capacity-3)
  (at truck-3 city-3-loc-2)
  (capacity truck-3 capacity-3)
  (at package-1 city-2-loc-1)
  (at package-2 city-2-loc-2)
  (at package-3 city-3-loc-2)
 )
 (:goal (and
  (at package-1 city-2-loc-2)
  (at package-2 city-3-loc-1)
  (at package-3 city-3-loc-1)
 ))
 (:metric minimize (total-cost))
)
