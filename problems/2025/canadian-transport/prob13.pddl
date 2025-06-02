; Canadian Transport sequential-1cities-7nodes-1000size-2degree-100mindistance-1trucks-5packages-6131884seed

(define (problem canadian-transport-sequential-1cities-7nodes-1000size-2degree-100mindistance-1trucks-5packages-6131884seed)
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
  package-5 - package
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
  ; 39,677 -> 133,370
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 33)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-1)
  ; 133,370 -> 39,677
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 33)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-0)
  ; 39,677 -> 337,687
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 30)
  (ROAD_GROUP city-1-loc-3 city-1-loc-2 group-0)
  ; 337,687 -> 39,677
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 30)
  (ROAD_GROUP city-1-loc-2 city-1-loc-3 group-1)
  ; 697,686 -> 337,687
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 36)
  (ROAD_GROUP city-1-loc-4 city-1-loc-2 group-1)
  ; 337,687 -> 697,686
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 36)
  (ROAD_GROUP city-1-loc-2 city-1-loc-4 group-0)
  ; 478,821 -> 337,687
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 20)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-2)
  ; 337,687 -> 478,821
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 20)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-2)
  ; 478,821 -> 697,686
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 26)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-0)
  ; 697,686 -> 478,821
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 26)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-1)
  ; 930,788 -> 697,686
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 26)
  (ROAD_GROUP city-1-loc-6 city-1-loc-4 group-0)
  ; 697,686 -> 930,788
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 26)
  (ROAD_GROUP city-1-loc-4 city-1-loc-6 group-0)
  ; 689,565 -> 697,686
  (road_unknown city-1-loc-7 city-1-loc-4)
  (= (road-length city-1-loc-7 city-1-loc-4) 13)
  (ROAD_GROUP city-1-loc-7 city-1-loc-4 group-2)
  ; 697,686 -> 689,565
  (road_unknown city-1-loc-4 city-1-loc-7)
  (= (road-length city-1-loc-4 city-1-loc-7) 13)
  (ROAD_GROUP city-1-loc-4 city-1-loc-7 group-2)
  ; 689,565 -> 478,821
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 34)
  (ROAD_GROUP city-1-loc-7 city-1-loc-5 group-0)
  ; 478,821 -> 689,565
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 34)
  (ROAD_GROUP city-1-loc-5 city-1-loc-7 group-1)
  ; 689,565 -> 930,788
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 33)
  (ROAD_GROUP city-1-loc-7 city-1-loc-6 group-1)
  ; 930,788 -> 689,565
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 33)
  (ROAD_GROUP city-1-loc-6 city-1-loc-7 group-1)
  (= (plow-cost group-0) 2008)
  (= (plow-cost group-1) 2854)
  (= (plow-cost group-2) 1651)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-6)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-5)
  (at package-5 city-1-loc-6)
 )
 (:goal (and
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-7)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-6)
  (at package-5 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
