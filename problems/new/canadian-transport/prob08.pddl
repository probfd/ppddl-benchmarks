; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-3packages-8431983seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-3packages-8431983seed)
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
  ; 341,383 -> 370,661
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 28)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-1)
  ; 370,661 -> 341,383
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 28)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-2)
  ; 84,659 -> 370,661
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 29)
  (ROAD_GROUP city-1-loc-4 city-1-loc-2 group-0)
  ; 370,661 -> 84,659
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 29)
  (ROAD_GROUP city-1-loc-2 city-1-loc-4 group-4)
  ; 84,659 -> 341,383
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 38)
  (ROAD_GROUP city-1-loc-4 city-1-loc-3 group-2)
  ; 341,383 -> 84,659
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 38)
  (ROAD_GROUP city-1-loc-3 city-1-loc-4 group-0)
  ; 733,514 -> 941,849
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 40)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-3)
  ; 941,849 -> 733,514
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 40)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-0)
  ; 733,514 -> 370,661
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 40)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-1)
  ; 370,661 -> 733,514
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 40)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-3)
  ; 733,514 -> 341,383
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 42)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-3)
  ; 341,383 -> 733,514
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 42)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-0)
  (= (plow-cost group-0) 1088)
  (= (plow-cost group-1) 2286)
  (= (plow-cost group-2) 1830)
  (= (plow-cost group-3) 1313)
  (= (plow-cost group-4) 1797)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-5)
 ))
 (:metric minimize (total-cost))
)
