; Canadian Transport sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-3packages-3342005seed

(define (problem canadian-transport-sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-3packages-3342005seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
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
  ; 406,401 -> 896,254
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 52)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-4)
  ; 896,254 -> 406,401
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 52)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-4)
  ; 828,48 -> 896,254
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 22)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-3)
  ; 896,254 -> 828,48
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 22)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-4)
  ; 828,48 -> 406,401
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 55)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-2)
  ; 406,401 -> 828,48
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 55)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-0)
  (= (plow-cost group-0) 1385)
  (= (plow-cost group-1) 2122)
  (= (plow-cost group-2) 1561)
  (= (plow-cost group-3) 1895)
  (= (plow-cost group-4) 2193)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
