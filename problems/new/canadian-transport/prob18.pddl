; Canadian Transport sequential-2cities-5nodes-1000size-2degree-100mindistance-1trucks-1packages-4004419seed

(define (problem canadian-transport-sequential-2cities-5nodes-1000size-2degree-100mindistance-1trucks-1packages-4004419seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-2-loc-4 - location
  city-2-loc-5 - location
  truck-1 - vehicle
  package-1 - package
  capacity-0 - capacity-number
  capacity-1 - capacity-number
  capacity-2 - capacity-number
  capacity-3 - capacity-number
  capacity-4 - capacity-number
  group-0 - road-group
  group-1 - road-group
  group-2 - road-group
 )
 (:init
  (= (total-cost) 0)
  (plow)
  (NEXT_GROUP group-0 group-1)
  (NEXT_GROUP group-1 group-2)
  (NEXT_GROUP group-2 END-GROUP)
  (current_group group-0)
  (capacity-predecessor capacity-0 capacity-1)
  (capacity-predecessor capacity-1 capacity-2)
  (capacity-predecessor capacity-2 capacity-3)
  (capacity-predecessor capacity-3 capacity-4)
  ; 561,39 -> 428,42
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 14)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-1)
  ; 428,42 -> 561,39
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 14)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-1)
  ; 573,495 -> 522,773
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 29)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-0)
  ; 522,773 -> 573,495
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 29)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-1)
  ; 284,161 -> 428,42
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 19)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-2)
  ; 428,42 -> 284,161
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 19)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-2)
  ; 284,161 -> 561,39
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 31)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-1)
  ; 561,39 -> 284,161
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 31)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-2)
  ; 284,161 -> 573,495
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 45)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-2)
  ; 573,495 -> 284,161
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 45)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-2)
  ; 324,928 -> 345,636
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 30)
  (ROAD_GROUP city-2-loc-2 city-2-loc-1 group-0)
  ; 345,636 -> 324,928
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 30)
  (ROAD_GROUP city-2-loc-1 city-2-loc-2 group-1)
  ; 271,263 -> 345,636
  (road_unknown city-2-loc-4 city-2-loc-1)
  (= (road-length city-2-loc-4 city-2-loc-1) 38)
  (ROAD_GROUP city-2-loc-4 city-2-loc-1 group-2)
  ; 345,636 -> 271,263
  (road_unknown city-2-loc-1 city-2-loc-4)
  (= (road-length city-2-loc-1 city-2-loc-4) 38)
  (ROAD_GROUP city-2-loc-1 city-2-loc-4 group-1)
  ; 271,263 -> 521,222
  (road_unknown city-2-loc-4 city-2-loc-3)
  (= (road-length city-2-loc-4 city-2-loc-3) 26)
  (ROAD_GROUP city-2-loc-4 city-2-loc-3 group-0)
  ; 521,222 -> 271,263
  (road_unknown city-2-loc-3 city-2-loc-4)
  (= (road-length city-2-loc-3 city-2-loc-4) 26)
  (ROAD_GROUP city-2-loc-3 city-2-loc-4 group-2)
  ; 831,188 -> 521,222
  (road_unknown city-2-loc-5 city-2-loc-3)
  (= (road-length city-2-loc-5 city-2-loc-3) 32)
  (ROAD_GROUP city-2-loc-5 city-2-loc-3 group-0)
  ; 521,222 -> 831,188
  (road_unknown city-2-loc-3 city-2-loc-5)
  (= (road-length city-2-loc-3 city-2-loc-5) 32)
  (ROAD_GROUP city-2-loc-3 city-2-loc-5 group-1)
  (road_unknown city-1-loc-1 city-2-loc-4)
  (= (road-length city-1-loc-1 city-2-loc-4) 183)
  (ROAD_GROUP city-1-loc-1 city-2-loc-4 group-2)
  (road_unknown city-2-loc-4 city-1-loc-1)
  (= (road-length city-2-loc-4 city-1-loc-1) 183)
  (ROAD_GROUP city-2-loc-4 city-1-loc-1 group-2)
  (= (plow-cost group-0) 4932)
  (= (plow-cost group-1) 7985)
  (= (plow-cost group-2) 10494)
  (at truck-1 city-2-loc-3)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-5)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
