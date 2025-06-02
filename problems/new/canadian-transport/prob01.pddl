; Canadian Transport sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-3packages-9932023seed

(define (problem canadian-transport-sequential-1cities-3nodes-1000size-2degree-100mindistance-1trucks-3packages-9932023seed)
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
  ; 31,636 -> 133,629
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 11)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-1)
  ; 133,629 -> 31,636
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 11)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-2)
  ; 507,367 -> 133,629
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 46)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 133,629 -> 507,367
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 46)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-2)
  ; 507,367 -> 31,636
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 55)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-1)
  ; 31,636 -> 507,367
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 55)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-2)
  (= (plow-cost group-0) 2141)
  (= (plow-cost group-1) 1482)
  (= (plow-cost group-2) 1132)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-1)
 ))
 (:metric minimize (total-cost))
)
