; Canadian Transport sequential-2cities-7nodes-1000size-2degree-100mindistance-1trucks-1packages-5447048seed

(define (problem canadian-transport-sequential-2cities-7nodes-1000size-2degree-100mindistance-1trucks-1packages-5447048seed)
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
  ; 645,359 -> 689,661
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 31)
  (ROAD_GROUP city-1-loc-3 city-1-loc-1 group-0)
  ; 689,661 -> 645,359
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 31)
  (ROAD_GROUP city-1-loc-1 city-1-loc-3 group-1)
  ; 966,609 -> 689,661
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 29)
  (ROAD_GROUP city-1-loc-4 city-1-loc-1 group-1)
  ; 689,661 -> 966,609
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 29)
  (ROAD_GROUP city-1-loc-1 city-1-loc-4 group-0)
  ; 900,258 -> 645,359
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 28)
  (ROAD_GROUP city-1-loc-5 city-1-loc-3 group-0)
  ; 645,359 -> 900,258
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 28)
  (ROAD_GROUP city-1-loc-3 city-1-loc-5 group-0)
  ; 900,258 -> 966,609
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 36)
  (ROAD_GROUP city-1-loc-5 city-1-loc-4 group-0)
  ; 966,609 -> 900,258
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 36)
  (ROAD_GROUP city-1-loc-4 city-1-loc-5 group-1)
  ; 305,487 -> 222,292
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 22)
  (ROAD_GROUP city-1-loc-7 city-1-loc-2 group-1)
  ; 222,292 -> 305,487
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 22)
  (ROAD_GROUP city-1-loc-2 city-1-loc-7 group-0)
  ; 305,487 -> 645,359
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 37)
  (ROAD_GROUP city-1-loc-7 city-1-loc-3 group-2)
  ; 645,359 -> 305,487
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 37)
  (ROAD_GROUP city-1-loc-3 city-1-loc-7 group-1)
  ; 305,487 -> 231,780
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 31)
  (ROAD_GROUP city-1-loc-7 city-1-loc-6 group-0)
  ; 231,780 -> 305,487
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 31)
  (ROAD_GROUP city-1-loc-6 city-1-loc-7 group-2)
  ; 304,606 -> 305,910
  (road_unknown city-2-loc-4 city-2-loc-1)
  (= (road-length city-2-loc-4 city-2-loc-1) 31)
  (ROAD_GROUP city-2-loc-4 city-2-loc-1 group-1)
  ; 305,910 -> 304,606
  (road_unknown city-2-loc-1 city-2-loc-4)
  (= (road-length city-2-loc-1 city-2-loc-4) 31)
  (ROAD_GROUP city-2-loc-1 city-2-loc-4 group-1)
  ; 304,606 -> 313,311
  (road_unknown city-2-loc-4 city-2-loc-2)
  (= (road-length city-2-loc-4 city-2-loc-2) 30)
  (ROAD_GROUP city-2-loc-4 city-2-loc-2 group-0)
  ; 313,311 -> 304,606
  (road_unknown city-2-loc-2 city-2-loc-4)
  (= (road-length city-2-loc-2 city-2-loc-4) 30)
  (ROAD_GROUP city-2-loc-2 city-2-loc-4 group-1)
  ; 304,606 -> 608,637
  (road_unknown city-2-loc-4 city-2-loc-3)
  (= (road-length city-2-loc-4 city-2-loc-3) 31)
  (ROAD_GROUP city-2-loc-4 city-2-loc-3 group-1)
  ; 608,637 -> 304,606
  (road_unknown city-2-loc-3 city-2-loc-4)
  (= (road-length city-2-loc-3 city-2-loc-4) 31)
  (ROAD_GROUP city-2-loc-3 city-2-loc-4 group-2)
  ; 369,748 -> 305,910
  (road_unknown city-2-loc-5 city-2-loc-1)
  (= (road-length city-2-loc-5 city-2-loc-1) 18)
  (ROAD_GROUP city-2-loc-5 city-2-loc-1 group-1)
  ; 305,910 -> 369,748
  (road_unknown city-2-loc-1 city-2-loc-5)
  (= (road-length city-2-loc-1 city-2-loc-5) 18)
  (ROAD_GROUP city-2-loc-1 city-2-loc-5 group-1)
  ; 369,748 -> 608,637
  (road_unknown city-2-loc-5 city-2-loc-3)
  (= (road-length city-2-loc-5 city-2-loc-3) 27)
  (ROAD_GROUP city-2-loc-5 city-2-loc-3 group-2)
  ; 608,637 -> 369,748
  (road_unknown city-2-loc-3 city-2-loc-5)
  (= (road-length city-2-loc-3 city-2-loc-5) 27)
  (ROAD_GROUP city-2-loc-3 city-2-loc-5 group-0)
  ; 369,748 -> 304,606
  (road_unknown city-2-loc-5 city-2-loc-4)
  (= (road-length city-2-loc-5 city-2-loc-4) 16)
  (ROAD_GROUP city-2-loc-5 city-2-loc-4 group-1)
  ; 304,606 -> 369,748
  (road_unknown city-2-loc-4 city-2-loc-5)
  (= (road-length city-2-loc-4 city-2-loc-5) 16)
  (ROAD_GROUP city-2-loc-4 city-2-loc-5 group-1)
  ; 907,722 -> 608,637
  (road_unknown city-2-loc-6 city-2-loc-3)
  (= (road-length city-2-loc-6 city-2-loc-3) 32)
  (ROAD_GROUP city-2-loc-6 city-2-loc-3 group-2)
  ; 608,637 -> 907,722
  (road_unknown city-2-loc-3 city-2-loc-6)
  (= (road-length city-2-loc-3 city-2-loc-6) 32)
  (ROAD_GROUP city-2-loc-3 city-2-loc-6 group-0)
  ; 144,701 -> 305,910
  (road_unknown city-2-loc-7 city-2-loc-1)
  (= (road-length city-2-loc-7 city-2-loc-1) 27)
  (ROAD_GROUP city-2-loc-7 city-2-loc-1 group-1)
  ; 305,910 -> 144,701
  (road_unknown city-2-loc-1 city-2-loc-7)
  (= (road-length city-2-loc-1 city-2-loc-7) 27)
  (ROAD_GROUP city-2-loc-1 city-2-loc-7 group-0)
  ; 144,701 -> 304,606
  (road_unknown city-2-loc-7 city-2-loc-4)
  (= (road-length city-2-loc-7 city-2-loc-4) 19)
  (ROAD_GROUP city-2-loc-7 city-2-loc-4 group-0)
  ; 304,606 -> 144,701
  (road_unknown city-2-loc-4 city-2-loc-7)
  (= (road-length city-2-loc-4 city-2-loc-7) 19)
  (ROAD_GROUP city-2-loc-4 city-2-loc-7 group-0)
  ; 144,701 -> 369,748
  (road_unknown city-2-loc-7 city-2-loc-5)
  (= (road-length city-2-loc-7 city-2-loc-5) 23)
  (ROAD_GROUP city-2-loc-7 city-2-loc-5 group-1)
  ; 369,748 -> 144,701
  (road_unknown city-2-loc-5 city-2-loc-7)
  (= (road-length city-2-loc-5 city-2-loc-7) 23)
  (ROAD_GROUP city-2-loc-5 city-2-loc-7 group-2)
  (road_unknown city-1-loc-1 city-2-loc-1)
  (= (road-length city-1-loc-1 city-2-loc-1) 164)
  (ROAD_GROUP city-1-loc-1 city-2-loc-1 group-2)
  (road_unknown city-2-loc-1 city-1-loc-1)
  (= (road-length city-2-loc-1 city-1-loc-1) 164)
  (ROAD_GROUP city-2-loc-1 city-1-loc-1 group-2)
  (= (plow-cost group-0) 6558)
  (= (plow-cost group-1) 8113)
  (= (plow-cost group-2) 10368)
  (at truck-1 city-2-loc-7)
  (capacity truck-1 capacity-4)
  (at package-1 city-2-loc-4)
 )
 (:goal (and
  (at package-1 city-2-loc-2)
 ))
 (:metric minimize (total-cost))
)
