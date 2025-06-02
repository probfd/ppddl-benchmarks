; Canadian Transport sequential-1cities-9nodes-1000size-2degree-100mindistance-1trucks-2packages-1271600seed

(define (problem canadian-transport-sequential-1cities-9nodes-1000size-2degree-100mindistance-1trucks-2packages-1271600seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-1-loc-7 - location
  city-1-loc-8 - location
  city-1-loc-9 - location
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
  ; 640,446 -> 663,189
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 26)
  (ROAD_GROUP city-1-loc-2 city-1-loc-1 group-0)
  ; 663,189 -> 640,446
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 26)
  (ROAD_GROUP city-1-loc-1 city-1-loc-2 group-2)
  ; 462,485 -> 640,446
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 19)
  (ROAD_GROUP city-1-loc-5 city-1-loc-2 group-2)
  ; 640,446 -> 462,485
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 19)
  (ROAD_GROUP city-1-loc-2 city-1-loc-5 group-1)
  ; 559,739 -> 640,446
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 31)
  (ROAD_GROUP city-1-loc-6 city-1-loc-2 group-1)
  ; 640,446 -> 559,739
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 31)
  (ROAD_GROUP city-1-loc-2 city-1-loc-6 group-0)
  ; 559,739 -> 800,829
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 26)
  (ROAD_GROUP city-1-loc-6 city-1-loc-4 group-0)
  ; 800,829 -> 559,739
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 26)
  (ROAD_GROUP city-1-loc-4 city-1-loc-6 group-1)
  ; 559,739 -> 462,485
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 28)
  (ROAD_GROUP city-1-loc-6 city-1-loc-5 group-2)
  ; 462,485 -> 559,739
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 28)
  (ROAD_GROUP city-1-loc-5 city-1-loc-6 group-2)
  ; 504,224 -> 663,189
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 17)
  (ROAD_GROUP city-1-loc-7 city-1-loc-1 group-0)
  ; 663,189 -> 504,224
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 17)
  (ROAD_GROUP city-1-loc-1 city-1-loc-7 group-2)
  ; 504,224 -> 640,446
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 26)
  (ROAD_GROUP city-1-loc-7 city-1-loc-2 group-0)
  ; 640,446 -> 504,224
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 26)
  (ROAD_GROUP city-1-loc-2 city-1-loc-7 group-0)
  ; 504,224 -> 244,76
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 30)
  (ROAD_GROUP city-1-loc-7 city-1-loc-3 group-1)
  ; 244,76 -> 504,224
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 30)
  (ROAD_GROUP city-1-loc-3 city-1-loc-7 group-1)
  ; 504,224 -> 462,485
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 27)
  (ROAD_GROUP city-1-loc-7 city-1-loc-5 group-1)
  ; 462,485 -> 504,224
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 27)
  (ROAD_GROUP city-1-loc-5 city-1-loc-7 group-0)
  ; 640,335 -> 663,189
  (road_unknown city-1-loc-8 city-1-loc-1)
  (= (road-length city-1-loc-8 city-1-loc-1) 15)
  (ROAD_GROUP city-1-loc-8 city-1-loc-1 group-1)
  ; 663,189 -> 640,335
  (road_unknown city-1-loc-1 city-1-loc-8)
  (= (road-length city-1-loc-1 city-1-loc-8) 15)
  (ROAD_GROUP city-1-loc-1 city-1-loc-8 group-0)
  ; 640,335 -> 640,446
  (road_unknown city-1-loc-8 city-1-loc-2)
  (= (road-length city-1-loc-8 city-1-loc-2) 12)
  (ROAD_GROUP city-1-loc-8 city-1-loc-2 group-0)
  ; 640,446 -> 640,335
  (road_unknown city-1-loc-2 city-1-loc-8)
  (= (road-length city-1-loc-2 city-1-loc-8) 12)
  (ROAD_GROUP city-1-loc-2 city-1-loc-8 group-2)
  ; 640,335 -> 462,485
  (road_unknown city-1-loc-8 city-1-loc-5)
  (= (road-length city-1-loc-8 city-1-loc-5) 24)
  (ROAD_GROUP city-1-loc-8 city-1-loc-5 group-0)
  ; 462,485 -> 640,335
  (road_unknown city-1-loc-5 city-1-loc-8)
  (= (road-length city-1-loc-5 city-1-loc-8) 24)
  (ROAD_GROUP city-1-loc-5 city-1-loc-8 group-1)
  ; 640,335 -> 504,224
  (road_unknown city-1-loc-8 city-1-loc-7)
  (= (road-length city-1-loc-8 city-1-loc-7) 18)
  (ROAD_GROUP city-1-loc-8 city-1-loc-7 group-2)
  ; 504,224 -> 640,335
  (road_unknown city-1-loc-7 city-1-loc-8)
  (= (road-length city-1-loc-7 city-1-loc-8) 18)
  (ROAD_GROUP city-1-loc-7 city-1-loc-8 group-2)
  ; 536,401 -> 663,189
  (road_unknown city-1-loc-9 city-1-loc-1)
  (= (road-length city-1-loc-9 city-1-loc-1) 25)
  (ROAD_GROUP city-1-loc-9 city-1-loc-1 group-1)
  ; 663,189 -> 536,401
  (road_unknown city-1-loc-1 city-1-loc-9)
  (= (road-length city-1-loc-1 city-1-loc-9) 25)
  (ROAD_GROUP city-1-loc-1 city-1-loc-9 group-0)
  ; 536,401 -> 640,446
  (road_unknown city-1-loc-9 city-1-loc-2)
  (= (road-length city-1-loc-9 city-1-loc-2) 12)
  (ROAD_GROUP city-1-loc-9 city-1-loc-2 group-2)
  ; 640,446 -> 536,401
  (road_unknown city-1-loc-2 city-1-loc-9)
  (= (road-length city-1-loc-2 city-1-loc-9) 12)
  (ROAD_GROUP city-1-loc-2 city-1-loc-9 group-2)
  ; 536,401 -> 462,485
  (road_unknown city-1-loc-9 city-1-loc-5)
  (= (road-length city-1-loc-9 city-1-loc-5) 12)
  (ROAD_GROUP city-1-loc-9 city-1-loc-5 group-0)
  ; 462,485 -> 536,401
  (road_unknown city-1-loc-5 city-1-loc-9)
  (= (road-length city-1-loc-5 city-1-loc-9) 12)
  (ROAD_GROUP city-1-loc-5 city-1-loc-9 group-1)
  ; 536,401 -> 504,224
  (road_unknown city-1-loc-9 city-1-loc-7)
  (= (road-length city-1-loc-9 city-1-loc-7) 18)
  (ROAD_GROUP city-1-loc-9 city-1-loc-7 group-0)
  ; 504,224 -> 536,401
  (road_unknown city-1-loc-7 city-1-loc-9)
  (= (road-length city-1-loc-7 city-1-loc-9) 18)
  (ROAD_GROUP city-1-loc-7 city-1-loc-9 group-1)
  ; 536,401 -> 640,335
  (road_unknown city-1-loc-9 city-1-loc-8)
  (= (road-length city-1-loc-9 city-1-loc-8) 13)
  (ROAD_GROUP city-1-loc-9 city-1-loc-8 group-2)
  ; 640,335 -> 536,401
  (road_unknown city-1-loc-8 city-1-loc-9)
  (= (road-length city-1-loc-8 city-1-loc-9) 13)
  (ROAD_GROUP city-1-loc-8 city-1-loc-9 group-0)
  (= (plow-cost group-0) 1136)
  (= (plow-cost group-1) 3000)
  (= (plow-cost group-2) 2447)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-9)
 )
 (:goal (and
  (at package-1 city-1-loc-6)
  (at package-2 city-1-loc-7)
 ))
 (:metric minimize (total-cost))
)
