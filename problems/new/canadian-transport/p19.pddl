; Canadian Transport sequential-1cities-8nodes-460size-8degree-460mindistance-1trucks-6packages-50961seed

(define (problem canadian-transport-sequential-1cities-8nodes-460size-8degree-460mindistance-1trucks-6packages-50961seed)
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
  truck-1 - vehicle
  package-1 - package
  package-2 - package
  package-3 - package
  package-4 - package
  package-5 - package
  package-6 - package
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
  ; 623,672 -> 57,1262
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 82)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 460)
  ; 57,1262 -> 623,672
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 82)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 460)
  ; 623,672 -> 637,37
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 64)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 460)
  ; 637,37 -> 623,672
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 64)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 460)
  ; 540,1501 -> 57,1262
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 54)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 460)
  ; 57,1262 -> 540,1501
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 54)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 460)
  ; 540,1501 -> 623,672
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 84)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 460)
  ; 623,672 -> 540,1501
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 84)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 460)
  ; 1494,471 -> 637,37
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 97)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 460)
  ; 637,37 -> 1494,471
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 97)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 460)
  ; 1494,471 -> 623,672
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 90)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 460)
  ; 623,672 -> 1494,471
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 90)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 460)
  ; 847,1125 -> 57,1262
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 81)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 460)
  ; 57,1262 -> 847,1125
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 81)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 460)
  ; 847,1125 -> 623,672
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 51)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 460)
  ; 623,672 -> 847,1125
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 51)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 460)
  ; 847,1125 -> 540,1501
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 49)
  (= (plow-cost city-1-loc-6 city-1-loc-4) 460)
  ; 540,1501 -> 847,1125
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 49)
  (= (plow-cost city-1-loc-4 city-1-loc-6) 460)
  ; 847,1125 -> 1494,471
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 92)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 460)
  ; 1494,471 -> 847,1125
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 92)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 460)
  ; 66,171 -> 637,37
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 59)
  (= (plow-cost city-1-loc-7 city-1-loc-2) 460)
  ; 637,37 -> 66,171
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 59)
  (= (plow-cost city-1-loc-2 city-1-loc-7) 460)
  ; 66,171 -> 623,672
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 75)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 460)
  ; 623,672 -> 66,171
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 75)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 460)
  ; 1550,1061 -> 623,672
  (road_unknown city-1-loc-8 city-1-loc-3)
  (= (road-length city-1-loc-8 city-1-loc-3) 101)
  (= (plow-cost city-1-loc-8 city-1-loc-3) 460)
  ; 623,672 -> 1550,1061
  (road_unknown city-1-loc-3 city-1-loc-8)
  (= (road-length city-1-loc-3 city-1-loc-8) 101)
  (= (plow-cost city-1-loc-3 city-1-loc-8) 460)
  ; 1550,1061 -> 1494,471
  (road_unknown city-1-loc-8 city-1-loc-5)
  (= (road-length city-1-loc-8 city-1-loc-5) 60)
  (= (plow-cost city-1-loc-8 city-1-loc-5) 460)
  ; 1494,471 -> 1550,1061
  (road_unknown city-1-loc-5 city-1-loc-8)
  (= (road-length city-1-loc-5 city-1-loc-8) 60)
  (= (plow-cost city-1-loc-5 city-1-loc-8) 460)
  ; 1550,1061 -> 847,1125
  (road_unknown city-1-loc-8 city-1-loc-6)
  (= (road-length city-1-loc-8 city-1-loc-6) 71)
  (= (plow-cost city-1-loc-8 city-1-loc-6) 460)
  ; 847,1125 -> 1550,1061
  (road_unknown city-1-loc-6 city-1-loc-8)
  (= (road-length city-1-loc-6 city-1-loc-8) 71)
  (= (plow-cost city-1-loc-6 city-1-loc-8) 460)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-6)
  (at package-4 city-1-loc-1)
  (at package-5 city-1-loc-6)
  (at package-6 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-4)
  (at package-5 city-1-loc-8)
  (at package-6 city-1-loc-5)
 ))
 (:metric minimize (total-cost))
)
