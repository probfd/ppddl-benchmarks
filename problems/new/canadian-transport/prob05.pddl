; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-1packages-3611794seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-1packages-3611794seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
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
  ; 445,377 -> 533,433
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 11)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-2)
  ; 533,433 -> 445,377
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 11)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 445,377 -> 92,445
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 36)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-2)
  ; 92,445 -> 445,377
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 36)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-2)
  ; 890,366 -> 533,433
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 37)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-1)
  ; 533,433 -> 890,366
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 37)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-0)
  ; 300,622 -> 533,433
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 30)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-0)
  ; 533,433 -> 300,622
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 30)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-2)
  ; 300,622 -> 92,445
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 28)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-2)
  ; 92,445 -> 300,622
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 28)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-1)
  ; 300,622 -> 445,377
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 29)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-1)
  ; 445,377 -> 300,622
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 29)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-0)
  (= (plow-cost group-0) 1172)
  (= (plow-cost group-1) 1432)
  (= (plow-cost group-2) 879)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-4)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
