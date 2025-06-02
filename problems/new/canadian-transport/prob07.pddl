; Canadian Transport sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-3packages-4506486seed

(define (problem canadian-transport-sequential-1cities-5nodes-1000size-2degree-100mindistance-1trucks-3packages-4506486seed)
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
  ; 506,393 -> 152,266
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 38)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-2)
  ; 152,266 -> 506,393
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 38)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 506,393 -> 642,313
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 16)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-0)
  ; 642,313 -> 506,393
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 16)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-2)
  ; 164,50 -> 152,266
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 22)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-2)
  ; 152,266 -> 164,50
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 22)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-1)
  ; 738,393 -> 642,313
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 13)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-1)
  ; 642,313 -> 738,393
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 13)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-0)
  ; 738,393 -> 506,393
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 24)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-1)
  ; 506,393 -> 738,393
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 24)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-1)
  (= (plow-cost group-0) 2070)
  (= (plow-cost group-1) 963)
  (= (plow-cost group-2) 1263)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-5)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
