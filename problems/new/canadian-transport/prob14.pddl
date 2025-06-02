; Canadian Transport sequential-1cities-9nodes-1000size-2degree-100mindistance-1trucks-1packages-6005222seed

(define (problem canadian-transport-sequential-1cities-9nodes-1000size-2degree-100mindistance-1trucks-1packages-6005222seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-1-loc-7 - location
  city-1-loc-8 - location
  city-1-loc-9 - location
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
  ; 512,648 -> 252,690
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 27)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-0)
  ; 252,690 -> 512,648
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 27)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-0)
  ; 861,8 -> 816,111
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 12)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-1)
  ; 816,111 -> 861,8
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 12)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-0)
  ; 530,118 -> 816,111
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 29)
  (ROAD_GROUP city-1-loc-6 city-1-loc-3 group-1)
  ; 816,111 -> 530,118
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 29)
  (ROAD_GROUP city-1-loc-3 city-1-loc-6 group-2)
  ; 230,113 -> 269,349
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 24)
  (ROAD_GROUP city-1-loc-7 city-1-loc-2 group-2)
  ; 269,349 -> 230,113
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 24)
  (ROAD_GROUP city-1-loc-2 city-1-loc-7 group-0)
  ; 230,113 -> 530,118
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 30)
  (ROAD_GROUP city-1-loc-7 city-1-loc-6 group-2)
  ; 530,118 -> 230,113
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 30)
  (ROAD_GROUP city-1-loc-6 city-1-loc-7 group-0)
  ; 544,486 -> 269,349
  (road_unknown city-1-loc-8 city-1-loc-2)
  (= (road-length city-1-loc-8 city-1-loc-2) 31)
  (ROAD_GROUP city-1-loc-8 city-1-loc-2 group-2)
  ; 269,349 -> 544,486
  (road_unknown city-1-loc-2 city-1-loc-8)
  (= (road-length city-1-loc-2 city-1-loc-8) 31)
  (ROAD_GROUP city-1-loc-2 city-1-loc-8 group-1)
  ; 544,486 -> 512,648
  (road_unknown city-1-loc-8 city-1-loc-4)
  (= (road-length city-1-loc-8 city-1-loc-4) 17)
  (ROAD_GROUP city-1-loc-8 city-1-loc-4 group-2)
  ; 512,648 -> 544,486
  (road_unknown city-1-loc-4 city-1-loc-8)
  (= (road-length city-1-loc-4 city-1-loc-8) 17)
  (ROAD_GROUP city-1-loc-4 city-1-loc-8 group-2)
  ; 788,549 -> 512,648
  (road_unknown city-1-loc-9 city-1-loc-4)
  (= (road-length city-1-loc-9 city-1-loc-4) 30)
  (ROAD_GROUP city-1-loc-9 city-1-loc-4 group-2)
  ; 512,648 -> 788,549
  (road_unknown city-1-loc-4 city-1-loc-9)
  (= (road-length city-1-loc-4 city-1-loc-9) 30)
  (ROAD_GROUP city-1-loc-4 city-1-loc-9 group-0)
  ; 788,549 -> 544,486
  (road_unknown city-1-loc-9 city-1-loc-8)
  (= (road-length city-1-loc-9 city-1-loc-8) 26)
  (ROAD_GROUP city-1-loc-9 city-1-loc-8 group-2)
  ; 544,486 -> 788,549
  (road_unknown city-1-loc-8 city-1-loc-9)
  (= (road-length city-1-loc-8 city-1-loc-9) 26)
  (ROAD_GROUP city-1-loc-8 city-1-loc-9 group-2)
  (= (plow-cost group-0) 2145)
  (= (plow-cost group-1) 2490)
  (= (plow-cost group-2) 2179)
  (at truck-1 city-1-loc-8)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-7)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
