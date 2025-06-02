; Canadian Transport sequential-2cities-3nodes-1000size-2degree-100mindistance-1trucks-2packages-1868247seed

(define (problem canadian-transport-sequential-2cities-3nodes-1000size-2degree-100mindistance-1trucks-2packages-1868247seed)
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
  ; 678,441 -> 473,548
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 24)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-3)
  ; 473,548 -> 678,441
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 24)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-1)
  ; 770,952 -> 473,548
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 51)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 473,548 -> 770,952
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 51)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-4)
  ; 770,952 -> 678,441
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 52)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-2)
  ; 678,441 -> 770,952
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 52)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-3)
  ; 437,758 -> 915,684
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 49)
  (ROAD_GROUP city-2-loc-2 city-2-loc-1 group-3)
  ; 915,684 -> 437,758
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 49)
  (ROAD_GROUP city-2-loc-1 city-2-loc-2 group-2)
  ; 162,701 -> 437,758
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 29)
  (ROAD_GROUP city-2-loc-3 city-2-loc-2 group-3)
  ; 437,758 -> 162,701
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 29)
  (ROAD_GROUP city-2-loc-2 city-2-loc-3 group-1)
  (road_unknown city-1-loc-3 city-2-loc-2)
  (= (road-length city-1-loc-3 city-2-loc-2) 168)
  (ROAD_GROUP city-1-loc-3 city-2-loc-2 group-4)
  (road_unknown city-2-loc-2 city-1-loc-3)
  (= (road-length city-2-loc-2 city-1-loc-3) 168)
  (ROAD_GROUP city-2-loc-2 city-1-loc-3 group-4)
  (= (plow-cost group-0) 5365)
  (= (plow-cost group-1) 4845)
  (= (plow-cost group-2) 4232)
  (= (plow-cost group-3) 3970)
  (= (plow-cost group-4) 5122)
  (at truck-1 city-2-loc-3)
  (capacity truck-1 capacity-4)
  (at package-1 city-2-loc-3)
  (at package-2 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-2-loc-3)
 ))
 (:metric minimize (total-cost))
)
