; Canadian Transport sequential-4cities-3nodes-100size-2degree-100mindistance-4trucks-4packages-2024seed

(define (problem canadian-transport-sequential-4cities-3nodes-100size-2degree-100mindistance-4trucks-4packages-2024seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-3-loc-1 - location
  city-3-loc-2 - location
  city-3-loc-3 - location
  city-4-loc-1 - location
  city-4-loc-2 - location
  city-4-loc-3 - location
  truck-1 - vehicle
  truck-2 - vehicle
  truck-3 - vehicle
  truck-4 - vehicle
  package-1 - package
  package-2 - package
  package-3 - package
  package-4 - package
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
  ; 30,123 -> 95,41
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 11)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 100)
  ; 95,41 -> 30,123
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 11)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 100)
  ; 144,130 -> 95,41
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 11)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 95,41 -> 144,130
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 11)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 81,117 -> 175,200
  (road_unknown city-2-loc-3 city-2-loc-1)
  (= (road-length city-2-loc-3 city-2-loc-1) 13)
  (= (plow-cost city-2-loc-3 city-2-loc-1) 100)
  ; 175,200 -> 81,117
  (road_unknown city-2-loc-1 city-2-loc-3)
  (= (road-length city-2-loc-1 city-2-loc-3) 13)
  (= (plow-cost city-2-loc-1 city-2-loc-3) 100)
  ; 81,117 -> 188,72
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 12)
  (= (plow-cost city-2-loc-3 city-2-loc-2) 100)
  ; 188,72 -> 81,117
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 12)
  (= (plow-cost city-2-loc-2 city-2-loc-3) 100)
  ; 131,23 -> 127,145
  (road_unknown city-3-loc-2 city-3-loc-1)
  (= (road-length city-3-loc-2 city-3-loc-1) 13)
  (= (plow-cost city-3-loc-2 city-3-loc-1) 100)
  ; 127,145 -> 131,23
  (road_unknown city-3-loc-1 city-3-loc-2)
  (= (road-length city-3-loc-1 city-3-loc-2) 13)
  (= (plow-cost city-3-loc-1 city-3-loc-2) 100)
  ; 223,181 -> 127,145
  (road_unknown city-3-loc-3 city-3-loc-1)
  (= (road-length city-3-loc-3 city-3-loc-1) 11)
  (= (plow-cost city-3-loc-3 city-3-loc-1) 100)
  ; 127,145 -> 223,181
  (road_unknown city-3-loc-1 city-3-loc-3)
  (= (road-length city-3-loc-1 city-3-loc-3) 11)
  (= (plow-cost city-3-loc-1 city-3-loc-3) 100)
  ; 87,45 -> 91,148
  (road_unknown city-4-loc-2 city-4-loc-1)
  (= (road-length city-4-loc-2 city-4-loc-1) 11)
  (= (plow-cost city-4-loc-2 city-4-loc-1) 100)
  ; 91,148 -> 87,45
  (road_unknown city-4-loc-1 city-4-loc-2)
  (= (road-length city-4-loc-1 city-4-loc-2) 11)
  (= (plow-cost city-4-loc-1 city-4-loc-2) 100)
  ; 3,99 -> 91,148
  (road_unknown city-4-loc-3 city-4-loc-1)
  (= (road-length city-4-loc-3 city-4-loc-1) 11)
  (= (plow-cost city-4-loc-3 city-4-loc-1) 100)
  ; 91,148 -> 3,99
  (road_unknown city-4-loc-1 city-4-loc-3)
  (= (road-length city-4-loc-1 city-4-loc-3) 11)
  (= (plow-cost city-4-loc-1 city-4-loc-3) 100)
  ; 3,99 -> 87,45
  (road_unknown city-4-loc-3 city-4-loc-2)
  (= (road-length city-4-loc-3 city-4-loc-2) 10)
  (= (plow-cost city-4-loc-3 city-4-loc-2) 100)
  ; 87,45 -> 3,99
  (road_unknown city-4-loc-2 city-4-loc-3)
  (= (road-length city-4-loc-2 city-4-loc-3) 10)
  (= (plow-cost city-4-loc-2 city-4-loc-3) 100)
  (road_unknown city-1-loc-3 city-2-loc-3)
  (= (road-length city-1-loc-3 city-2-loc-3) 14)
  (= (plow-cost city-1-loc-3 city-2-loc-3) 100)
  (road_unknown city-2-loc-3 city-1-loc-3)
  (= (road-length city-2-loc-3 city-1-loc-3) 14)
  (= (plow-cost city-2-loc-3 city-1-loc-3) 100)
  (road_unknown city-1-loc-3 city-3-loc-2)
  (= (road-length city-1-loc-3 city-3-loc-2) 22)
  (= (plow-cost city-1-loc-3 city-3-loc-2) 100)
  (road_unknown city-3-loc-2 city-1-loc-3)
  (= (road-length city-3-loc-2 city-1-loc-3) 22)
  (= (plow-cost city-3-loc-2 city-1-loc-3) 100)
  (road_unknown city-1-loc-3 city-4-loc-2)
  (= (road-length city-1-loc-3 city-4-loc-2) 17)
  (= (plow-cost city-1-loc-3 city-4-loc-2) 100)
  (road_unknown city-4-loc-2 city-1-loc-3)
  (= (road-length city-4-loc-2 city-1-loc-3) 17)
  (= (plow-cost city-4-loc-2 city-1-loc-3) 100)
  (road_unknown city-2-loc-2 city-3-loc-2)
  (= (road-length city-2-loc-2 city-3-loc-2) 16)
  (= (plow-cost city-2-loc-2 city-3-loc-2) 100)
  (road_unknown city-3-loc-2 city-2-loc-2)
  (= (road-length city-3-loc-2 city-2-loc-2) 16)
  (= (plow-cost city-3-loc-2 city-2-loc-2) 100)
  (road_unknown city-2-loc-1 city-4-loc-3)
  (= (road-length city-2-loc-1 city-4-loc-3) 11)
  (= (plow-cost city-2-loc-1 city-4-loc-3) 100)
  (road_unknown city-4-loc-3 city-2-loc-1)
  (= (road-length city-4-loc-3 city-2-loc-1) 11)
  (= (plow-cost city-4-loc-3 city-2-loc-1) 100)
  (road_unknown city-3-loc-3 city-4-loc-2)
  (= (road-length city-3-loc-3 city-4-loc-2) 16)
  (= (plow-cost city-3-loc-3 city-4-loc-2) 100)
  (road_unknown city-4-loc-2 city-3-loc-3)
  (= (road-length city-4-loc-2 city-3-loc-3) 16)
  (= (plow-cost city-4-loc-2 city-3-loc-3) 100)
  (at truck-1 city-3-loc-2)
  (capacity truck-1 capacity-3)
  (at truck-2 city-3-loc-1)
  (capacity truck-2 capacity-3)
  (at truck-3 city-3-loc-2)
  (capacity truck-3 capacity-2)
  (at truck-4 city-2-loc-2)
  (capacity truck-4 capacity-2)
  (at package-1 city-3-loc-3)
  (at package-2 city-2-loc-3)
  (at package-3 city-1-loc-1)
  (at package-4 city-4-loc-2)
 )
 (:goal (and
  (at package-1 city-3-loc-2)
  (at package-2 city-4-loc-3)
  (at package-3 city-4-loc-2)
  (at package-4 city-2-loc-2)
 ))
 (:metric minimize (total-cost))
)
