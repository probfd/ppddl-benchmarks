; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-5packages-1604074seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-5packages-1604074seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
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
  ; 617,642 -> 904,644
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 29)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-1)
  ; 904,644 -> 617,642
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 29)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-2)
  ; 525,964 -> 617,642
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 34)
  (ROAD_GROUP city-1-loc-4 city-1-loc-2 group-3)
  ; 617,642 -> 525,964
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 34)
  (ROAD_GROUP city-1-loc-2 city-1-loc-4 group-1)
  ; 541,527 -> 904,644
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 39)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-2)
  ; 904,644 -> 541,527
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 39)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-1)
  ; 541,527 -> 617,642
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 14)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-3)
  ; 617,642 -> 541,527
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 14)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-3)
  ; 541,527 -> 463,153
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 39)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-1)
  ; 463,153 -> 541,527
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 39)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-1)
  (= (plow-cost group-0) 2281)
  (= (plow-cost group-1) 2225)
  (= (plow-cost group-2) 1945)
  (= (plow-cost group-3) 1327)
  (= (plow-cost group-4) 2127)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-1)
  (at package-5 city-1-loc-4)
 )
 (:goal (and
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-5)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-3)
  (at package-5 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
