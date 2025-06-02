; Canadian Transport sequential-1cities-7nodes-1000size-2degree-100mindistance-1trucks-4packages-2086786seed

(define (problem canadian-transport-sequential-1cities-7nodes-1000size-2degree-100mindistance-1trucks-4packages-2086786seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-1-loc-7 - location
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
  ; 572,173 -> 782,408
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 32)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 782,408 -> 572,173
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 32)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 444,202 -> 572,173
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 14)
  (ROAD_GROUP city-1-loc-4 city-1-loc-3 group-2)
  ; 572,173 -> 444,202
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 14)
  (ROAD_GROUP city-1-loc-3 city-1-loc-4 group-0)
  ; 372,910 -> 387,585
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 33)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-0)
  ; 387,585 -> 372,910
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 33)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-2)
  ; 542,562 -> 782,408
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 29)
  (ROAD_GROUP city-1-loc-6 city-1-loc-1 group-1)
  ; 782,408 -> 542,562
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 29)
  (ROAD_GROUP city-1-loc-1 city-1-loc-6 group-0)
  ; 542,562 -> 387,585
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 16)
  (ROAD_GROUP city-1-loc-6 city-1-loc-2 group-2)
  ; 387,585 -> 542,562
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 16)
  (ROAD_GROUP city-1-loc-2 city-1-loc-6 group-0)
  ; 776,3 -> 572,173
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 27)
  (ROAD_GROUP city-1-loc-7 city-1-loc-3 group-0)
  ; 572,173 -> 776,3
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 27)
  (ROAD_GROUP city-1-loc-3 city-1-loc-7 group-1)
  (= (plow-cost group-0) 2375)
  (= (plow-cost group-1) 1233)
  (= (plow-cost group-2) 1640)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-6)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-7)
  (at package-4 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
