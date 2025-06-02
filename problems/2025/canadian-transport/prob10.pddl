; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-5packages-1236574seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-5packages-1236574seed)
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
  ; 609,746 -> 796,647
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 22)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-2)
  ; 796,647 -> 609,746
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 22)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-2)
  ; 609,746 -> 394,994
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 33)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-1)
  ; 394,994 -> 609,746
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 33)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-3)
  ; 520,415 -> 796,647
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 37)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-1)
  ; 796,647 -> 520,415
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 37)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-4)
  ; 520,415 -> 609,746
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 35)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-3)
  ; 609,746 -> 520,415
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 35)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-1)
  ; 520,415 -> 246,230
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 34)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-4)
  ; 246,230 -> 520,415
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 34)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-0)
  (= (plow-cost group-0) 1449)
  (= (plow-cost group-1) 1124)
  (= (plow-cost group-2) 2123)
  (= (plow-cost group-3) 894)
  (= (plow-cost group-4) 1320)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-4)
  (at package-5 city-1-loc-3)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-1)
  (at package-5 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
