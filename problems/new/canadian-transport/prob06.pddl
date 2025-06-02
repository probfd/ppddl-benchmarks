; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-2packages-3879215seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-2packages-3879215seed)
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
  ; 297,504 -> 602,480
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 31)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-2)
  ; 602,480 -> 297,504
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 31)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 609,908 -> 602,480
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 43)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-2)
  ; 602,480 -> 609,908
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 43)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-1)
  ; 291,647 -> 602,480
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 36)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-2)
  ; 602,480 -> 291,647
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 36)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-1)
  ; 291,647 -> 53,940
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 38)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-1)
  ; 53,940 -> 291,647
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 38)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-0)
  ; 291,647 -> 297,504
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 15)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-0)
  ; 297,504 -> 291,647
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 15)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-0)
  ; 291,647 -> 609,908
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 42)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-0)
  ; 609,908 -> 291,647
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 42)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-1)
  (= (plow-cost group-0) 1469)
  (= (plow-cost group-1) 1136)
  (= (plow-cost group-2) 2519)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-3)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-5)
 ))
 (:metric minimize (total-cost))
)
