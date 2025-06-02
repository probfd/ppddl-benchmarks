; Canadian Transport sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-5packages-9305491seed

(define (problem canadian-transport-sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-5packages-9305491seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  truck-1 - vehicle
  package-1 - package
  package-2 - package
  package-3 - package
  package-4 - package
  package-5 - package
  capacity-0 - capacity-number
  capacity-1 - capacity-number
  capacity-2 - capacity-number
  capacity-3 - capacity-number
  capacity-4 - capacity-number
  group-0 - road-group
  group-1 - road-group
  group-2 - road-group
  group-3 - road-group
  group-4 - road-group
 )
 (:init
  (= (total-cost) 0)
  (plow)
  (NEXT_GROUP group-0 group-1)
  (NEXT_GROUP group-1 group-2)
  (NEXT_GROUP group-2 group-3)
  (NEXT_GROUP group-3 group-4)
  (NEXT_GROUP group-4 END-GROUP)
  (current_group group-0)
  (capacity-predecessor capacity-0 capacity-1)
  (capacity-predecessor capacity-1 capacity-2)
  (capacity-predecessor capacity-2 capacity-3)
  (capacity-predecessor capacity-3 capacity-4)
  ; 403,562 -> 826,587
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 43)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-4)
  ; 826,587 -> 403,562
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 43)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-3)
  ; 718,414 -> 826,587
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 21)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-3)
  ; 826,587 -> 718,414
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 21)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-3)
  ; 718,414 -> 403,562
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 35)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-2)
  ; 403,562 -> 718,414
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 35)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-1)
  (= (plow-cost group-0) 931)
  (= (plow-cost group-1) 1037)
  (= (plow-cost group-2) 1184)
  (= (plow-cost group-3) 1042)
  (= (plow-cost group-4) 924)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-1)
  (at package-5 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-2)
  (at package-4 city-1-loc-2)
  (at package-5 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
