; Canadian Transport sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-4packages-9527291seed

(define (problem canadian-transport-sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-4packages-9527291seed)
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
  ; 166,283 -> 288,763
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 50)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-4)
  ; 288,763 -> 166,283
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 50)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-2)
  ; 542,497 -> 288,763
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 37)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 288,763 -> 542,497
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 37)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-1)
  ; 542,497 -> 166,283
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 44)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-2)
  ; 166,283 -> 542,497
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 44)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-2)
  (= (plow-cost group-0) 1785)
  (= (plow-cost group-1) 1237)
  (= (plow-cost group-2) 1788)
  (= (plow-cost group-3) 1360)
  (= (plow-cost group-4) 1661)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-3)
  (at package-4 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
