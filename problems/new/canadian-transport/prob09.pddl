; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-4packages-4370353seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-4packages-4370353seed)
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
  ; 148,554 -> 560,668
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 43)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 560,668 -> 148,554
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 43)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 148,554 -> 189,323
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 24)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-0)
  ; 189,323 -> 148,554
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 24)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-1)
  ; 734,958 -> 560,668
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 34)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-1)
  ; 560,668 -> 734,958
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 34)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-2)
  ; 525,327 -> 560,668
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 35)
  (ROAD_GROUP city-1-loc-5 city-1-loc-1 group-2)
  ; 560,668 -> 525,327
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 35)
  (ROAD_GROUP city-1-loc-1 city-1-loc-5 group-2)
  ; 525,327 -> 189,323
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 34)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-0)
  ; 189,323 -> 525,327
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 34)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-0)
  ; 525,327 -> 148,554
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 44)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-2)
  ; 148,554 -> 525,327
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 44)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-2)
  (= (plow-cost group-0) 1598)
  (= (plow-cost group-1) 2026)
  (= (plow-cost group-2) 1514)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-5)
 ))
 (:metric minimize (total-cost))
)
