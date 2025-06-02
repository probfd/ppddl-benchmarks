; Canadian Transport sequential-2cities-7nodes-1000size-2degree-100mindistance-1trucks-3packages-5464342seed

(define (problem canadian-transport-sequential-2cities-7nodes-1000size-2degree-100mindistance-1trucks-3packages-5464342seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-1-loc-7 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-2-loc-4 - location
  city-2-loc-5 - location
  city-2-loc-6 - location
  city-2-loc-7 - location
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
  ; 448,561 -> 559,463
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 15)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-1)
  ; 559,463 -> 448,561
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 15)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-0)
  ; 697,241 -> 559,463
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 27)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-0)
  ; 559,463 -> 697,241
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 27)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-1)
  ; 359,143 -> 697,241
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 36)
  (ROAD_GROUP city-1-loc-4 city-1-loc-3 group-0)
  ; 697,241 -> 359,143
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 36)
  (ROAD_GROUP city-1-loc-3 city-1-loc-4 group-2)
  ; 138,195 -> 359,143
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 23)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-2)
  ; 359,143 -> 138,195
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 23)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-2)
  ; 841,471 -> 559,463
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 29)
  (ROAD_GROUP city-1-loc-6 city-1-loc-1 group-0)
  ; 559,463 -> 841,471
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 29)
  (ROAD_GROUP city-1-loc-1 city-1-loc-6 group-0)
  ; 841,471 -> 697,241
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 28)
  (ROAD_GROUP city-1-loc-6 city-1-loc-3 group-0)
  ; 697,241 -> 841,471
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 28)
  (ROAD_GROUP city-1-loc-3 city-1-loc-6 group-1)
  ; 627,603 -> 559,463
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 16)
  (ROAD_GROUP city-1-loc-7 city-1-loc-1 group-0)
  ; 559,463 -> 627,603
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 16)
  (ROAD_GROUP city-1-loc-1 city-1-loc-7 group-1)
  ; 627,603 -> 448,561
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 19)
  (ROAD_GROUP city-1-loc-7 city-1-loc-2 group-2)
  ; 448,561 -> 627,603
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 19)
  (ROAD_GROUP city-1-loc-2 city-1-loc-7 group-2)
  ; 627,603 -> 841,471
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 26)
  (ROAD_GROUP city-1-loc-7 city-1-loc-6 group-0)
  ; 841,471 -> 627,603
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 26)
  (ROAD_GROUP city-1-loc-6 city-1-loc-7 group-2)
  ; 938,530 -> 803,781
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 29)
  (ROAD_GROUP city-2-loc-2 city-2-loc-1 group-2)
  ; 803,781 -> 938,530
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 29)
  (ROAD_GROUP city-2-loc-1 city-2-loc-2 group-0)
  ; 661,668 -> 803,781
  (road_unknown city-2-loc-3 city-2-loc-1)
  (= (road-length city-2-loc-3 city-2-loc-1) 19)
  (ROAD_GROUP city-2-loc-3 city-2-loc-1 group-1)
  ; 803,781 -> 661,668
  (road_unknown city-2-loc-1 city-2-loc-3)
  (= (road-length city-2-loc-1 city-2-loc-3) 19)
  (ROAD_GROUP city-2-loc-1 city-2-loc-3 group-1)
  ; 661,668 -> 938,530
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 31)
  (ROAD_GROUP city-2-loc-3 city-2-loc-2 group-0)
  ; 938,530 -> 661,668
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 31)
  (ROAD_GROUP city-2-loc-2 city-2-loc-3 group-0)
  ; 421,485 -> 661,668
  (road_unknown city-2-loc-5 city-2-loc-3)
  (= (road-length city-2-loc-5 city-2-loc-3) 31)
  (ROAD_GROUP city-2-loc-5 city-2-loc-3 group-2)
  ; 661,668 -> 421,485
  (road_unknown city-2-loc-3 city-2-loc-5)
  (= (road-length city-2-loc-3 city-2-loc-5) 31)
  (ROAD_GROUP city-2-loc-3 city-2-loc-5 group-1)
  ; 421,485 -> 225,326
  (road_unknown city-2-loc-5 city-2-loc-4)
  (= (road-length city-2-loc-5 city-2-loc-4) 26)
  (ROAD_GROUP city-2-loc-5 city-2-loc-4 group-0)
  ; 225,326 -> 421,485
  (road_unknown city-2-loc-4 city-2-loc-5)
  (= (road-length city-2-loc-4 city-2-loc-5) 26)
  (ROAD_GROUP city-2-loc-4 city-2-loc-5 group-0)
  ; 587,929 -> 803,781
  (road_unknown city-2-loc-6 city-2-loc-1)
  (= (road-length city-2-loc-6 city-2-loc-1) 27)
  (ROAD_GROUP city-2-loc-6 city-2-loc-1 group-0)
  ; 803,781 -> 587,929
  (road_unknown city-2-loc-1 city-2-loc-6)
  (= (road-length city-2-loc-1 city-2-loc-6) 27)
  (ROAD_GROUP city-2-loc-1 city-2-loc-6 group-0)
  ; 587,929 -> 661,668
  (road_unknown city-2-loc-6 city-2-loc-3)
  (= (road-length city-2-loc-6 city-2-loc-3) 28)
  (ROAD_GROUP city-2-loc-6 city-2-loc-3 group-0)
  ; 661,668 -> 587,929
  (road_unknown city-2-loc-3 city-2-loc-6)
  (= (road-length city-2-loc-3 city-2-loc-6) 28)
  (ROAD_GROUP city-2-loc-3 city-2-loc-6 group-0)
  ; 989,657 -> 803,781
  (road_unknown city-2-loc-7 city-2-loc-1)
  (= (road-length city-2-loc-7 city-2-loc-1) 23)
  (ROAD_GROUP city-2-loc-7 city-2-loc-1 group-1)
  ; 803,781 -> 989,657
  (road_unknown city-2-loc-1 city-2-loc-7)
  (= (road-length city-2-loc-1 city-2-loc-7) 23)
  (ROAD_GROUP city-2-loc-1 city-2-loc-7 group-2)
  ; 989,657 -> 938,530
  (road_unknown city-2-loc-7 city-2-loc-2)
  (= (road-length city-2-loc-7 city-2-loc-2) 14)
  (ROAD_GROUP city-2-loc-7 city-2-loc-2 group-0)
  ; 938,530 -> 989,657
  (road_unknown city-2-loc-2 city-2-loc-7)
  (= (road-length city-2-loc-2 city-2-loc-7) 14)
  (ROAD_GROUP city-2-loc-2 city-2-loc-7 group-1)
  ; 989,657 -> 661,668
  (road_unknown city-2-loc-7 city-2-loc-3)
  (= (road-length city-2-loc-7 city-2-loc-3) 33)
  (ROAD_GROUP city-2-loc-7 city-2-loc-3 group-2)
  ; 661,668 -> 989,657
  (road_unknown city-2-loc-3 city-2-loc-7)
  (= (road-length city-2-loc-3 city-2-loc-7) 33)
  (ROAD_GROUP city-2-loc-3 city-2-loc-7 group-2)
  (road_unknown city-1-loc-1 city-2-loc-4)
  (= (road-length city-1-loc-1 city-2-loc-4) 168)
  (ROAD_GROUP city-1-loc-1 city-2-loc-4 group-1)
  (road_unknown city-2-loc-4 city-1-loc-1)
  (= (road-length city-2-loc-4 city-1-loc-1) 168)
  (ROAD_GROUP city-2-loc-4 city-1-loc-1 group-1)
  (= (plow-cost group-0) 7945)
  (= (plow-cost group-1) 8069)
  (= (plow-cost group-2) 12117)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-2-loc-4)
  (at package-2 city-2-loc-3)
  (at package-3 city-2-loc-1)
 ))
 (:metric minimize (total-cost))
)
