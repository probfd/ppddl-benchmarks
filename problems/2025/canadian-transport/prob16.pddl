; Canadian Transport sequential-2cities-3nodes-1000size-2degree-100mindistance-1trucks-2packages-1836069seed

(define (problem canadian-transport-sequential-2cities-3nodes-1000size-2degree-100mindistance-1trucks-2packages-1836069seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  truck-1 - vehicle
  package-1 - package
  package-2 - package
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
  ; 201,541 -> 271,292
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 26)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-2)
  ; 271,292 -> 201,541
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 26)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-0)
  ; 115,107 -> 271,292
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 25)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 271,292 -> 115,107
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 25)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-1)
  ; 115,107 -> 201,541
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 45)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-1)
  ; 201,541 -> 115,107
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 45)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-1)
  ; 780,306 -> 339,474
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 48)
  (ROAD_GROUP city-2-loc-2 city-2-loc-1 group-2)
  ; 339,474 -> 780,306
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 48)
  (ROAD_GROUP city-2-loc-1 city-2-loc-2 group-2)
  ; 341,291 -> 339,474
  (road_unknown city-2-loc-3 city-2-loc-1)
  (= (road-length city-2-loc-3 city-2-loc-1) 19)
  (ROAD_GROUP city-2-loc-3 city-2-loc-1 group-2)
  ; 339,474 -> 341,291
  (road_unknown city-2-loc-1 city-2-loc-3)
  (= (road-length city-2-loc-1 city-2-loc-3) 19)
  (ROAD_GROUP city-2-loc-1 city-2-loc-3 group-0)
  ; 341,291 -> 780,306
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 44)
  (ROAD_GROUP city-2-loc-3 city-2-loc-2 group-0)
  ; 780,306 -> 341,291
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 44)
  (ROAD_GROUP city-2-loc-2 city-2-loc-3 group-1)
  (road_unknown city-1-loc-1 city-2-loc-1)
  (= (road-length city-1-loc-1 city-2-loc-1) 208)
  (ROAD_GROUP city-1-loc-1 city-2-loc-1 group-0)
  (road_unknown city-2-loc-1 city-1-loc-1)
  (= (road-length city-2-loc-1 city-1-loc-1) 208)
  (ROAD_GROUP city-2-loc-1 city-1-loc-1 group-0)
  (= (plow-cost group-0) 5343)
  (= (plow-cost group-1) 6786)
  (= (plow-cost group-2) 5660)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-2)
  (at package-2 city-2-loc-3)
 )
 (:goal (and
  (at package-1 city-2-loc-3)
  (at package-2 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
