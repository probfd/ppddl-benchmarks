; Canadian Transport sequential-3cities-3nodes-1000size-2degree-100mindistance-2trucks-4packages-123seed

(define (problem canadian-transport-sequential-3cities-3nodes-1000size-2degree-100mindistance-2trucks-4packages-123seed)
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
  truck-1 - vehicle
  truck-2 - vehicle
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
  ; 89,787 -> 53,274
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 52)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 100)
  ; 53,274 -> 89,787
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 52)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 100)
  ; 417,272 -> 53,274
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 37)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 53,274 -> 417,272
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 37)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 345,574 -> 163,138
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 48)
  (= (plow-cost city-2-loc-2 city-2-loc-1) 100)
  ; 163,138 -> 345,574
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 48)
  (= (plow-cost city-2-loc-1 city-2-loc-2) 100)
  ; 341,718 -> 345,574
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 15)
  (= (plow-cost city-2-loc-3 city-2-loc-2) 100)
  ; 345,574 -> 341,718
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 15)
  (= (plow-cost city-2-loc-2 city-2-loc-3) 100)
  ; 787,312 -> 271,480
  (road_unknown city-3-loc-3 city-3-loc-1)
  (= (road-length city-3-loc-3 city-3-loc-1) 55)
  (= (plow-cost city-3-loc-3 city-3-loc-1) 100)
  ; 271,480 -> 787,312
  (road_unknown city-3-loc-1 city-3-loc-3)
  (= (road-length city-3-loc-1 city-3-loc-3) 55)
  (= (plow-cost city-3-loc-1 city-3-loc-3) 100)
  ; 787,312 -> 857,37
  (road_unknown city-3-loc-3 city-3-loc-2)
  (= (road-length city-3-loc-3 city-3-loc-2) 29)
  (= (plow-cost city-3-loc-3 city-3-loc-2) 100)
  ; 857,37 -> 787,312
  (road_unknown city-3-loc-2 city-3-loc-3)
  (= (road-length city-3-loc-2 city-3-loc-3) 29)
  (= (plow-cost city-3-loc-2 city-3-loc-3) 100)
  (road_unknown city-1-loc-3 city-2-loc-1)
  (= (road-length city-1-loc-3 city-2-loc-1) 176)
  (= (plow-cost city-1-loc-3 city-2-loc-1) 100)
  (road_unknown city-2-loc-1 city-1-loc-3)
  (= (road-length city-2-loc-1 city-1-loc-3) 176)
  (= (plow-cost city-2-loc-1 city-1-loc-3) 100)
  (road_unknown city-1-loc-3 city-3-loc-1)
  (= (road-length city-1-loc-3 city-3-loc-1) 187)
  (= (plow-cost city-1-loc-3 city-3-loc-1) 100)
  (road_unknown city-3-loc-1 city-1-loc-3)
  (= (road-length city-3-loc-1 city-1-loc-3) 187)
  (= (plow-cost city-3-loc-1 city-1-loc-3) 100)
  (road_unknown city-2-loc-2 city-3-loc-1)
  (= (road-length city-2-loc-2 city-3-loc-1) 193)
  (= (plow-cost city-2-loc-2 city-3-loc-1) 100)
  (road_unknown city-3-loc-1 city-2-loc-2)
  (= (road-length city-3-loc-1 city-2-loc-2) 193)
  (= (plow-cost city-3-loc-1 city-2-loc-2) 100)
  (at truck-1 city-2-loc-3)
  (capacity truck-1 capacity-3)
  (at truck-2 city-1-loc-3)
  (capacity truck-2 capacity-4)
  (at package-1 city-3-loc-3)
  (at package-2 city-2-loc-1)
  (at package-3 city-2-loc-3)
  (at package-4 city-3-loc-2)
 )
 (:goal (and
  (at package-1 city-3-loc-2)
  (at package-2 city-3-loc-3)
  (at package-3 city-2-loc-2)
  (at package-4 city-3-loc-1)
 ))
 (:metric minimize (total-cost))
)
