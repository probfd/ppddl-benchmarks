; Canadian Transport sequential-1cities-6nodes-260size-6degree-260mindistance-1trucks-4packages-34477seed

(define (problem canadian-transport-sequential-1cities-6nodes-260size-6degree-260mindistance-1trucks-4packages-34477seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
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
 )
 (:init
  (= (total-cost) 0)
  (plow)
  (capacity-predecessor capacity-0 capacity-1)
  (capacity-predecessor capacity-1 capacity-2)
  (capacity-predecessor capacity-2 capacity-3)
  (capacity-predecessor capacity-3 capacity-4)
  ; 306,526 -> 82,316
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 31)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 260)
  ; 82,316 -> 306,526
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 31)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 260)
  ; 757,656 -> 306,526
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 47)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 260)
  ; 306,526 -> 757,656
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 47)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 260)
  ; 484,162 -> 82,316
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 43)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 260)
  ; 82,316 -> 484,162
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 43)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 260)
  ; 484,162 -> 306,526
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 41)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 260)
  ; 306,526 -> 484,162
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 41)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 260)
  ; 484,162 -> 757,656
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 57)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 260)
  ; 757,656 -> 484,162
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 57)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 260)
  ; 823,346 -> 306,526
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 55)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 260)
  ; 306,526 -> 823,346
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 55)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 260)
  ; 823,346 -> 757,656
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 32)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 260)
  ; 757,656 -> 823,346
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 32)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 260)
  ; 823,346 -> 484,162
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 39)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 260)
  ; 484,162 -> 823,346
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 39)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 260)
  ; 738,60 -> 484,162
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 28)
  (= (plow-cost city-1-loc-6 city-1-loc-4) 260)
  ; 484,162 -> 738,60
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 28)
  (= (plow-cost city-1-loc-4 city-1-loc-6) 260)
  ; 738,60 -> 823,346
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 30)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 260)
  ; 823,346 -> 738,60
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 30)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 260)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-6)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-2)
  (at package-4 city-1-loc-6)
 ))
 (:metric minimize (total-cost))
)
