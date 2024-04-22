; Canadian Transport sequential-1cities-8nodes-500size-8degree-500mindistance-1trucks-6packages-34477seed

(define (problem canadian-transport-sequential-1cities-8nodes-500size-8degree-500mindistance-1trucks-6packages-34477seed)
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
  ; 464,1045 -> 1026,1629
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 81)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 500)
  ; 1026,1629 -> 464,1045
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 81)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 500)
  ; 67,1583 -> 1026,1629
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 96)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 500)
  ; 1026,1629 -> 67,1583
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 96)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 500)
  ; 67,1583 -> 464,1045
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 67)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 500)
  ; 464,1045 -> 67,1583
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 67)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 500)
  ; 720,167 -> 464,1045
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 92)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 500)
  ; 464,1045 -> 720,167
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 92)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 500)
  ; 1084,833 -> 1026,1629
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 80)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 500)
  ; 1026,1629 -> 1084,833
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 80)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 500)
  ; 1084,833 -> 464,1045
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 66)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 500)
  ; 464,1045 -> 1084,833
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 66)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 500)
  ; 1084,833 -> 720,167
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 76)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 500)
  ; 720,167 -> 1084,833
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 76)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 500)
  ; 1494,1345 -> 1026,1629
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 55)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 500)
  ; 1026,1629 -> 1494,1345
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 55)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 500)
  ; 1494,1345 -> 464,1045
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 108)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 500)
  ; 464,1045 -> 1494,1345
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 108)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 500)
  ; 1494,1345 -> 1084,833
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 66)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 500)
  ; 1084,833 -> 1494,1345
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 66)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 500)
  ; 1391,130 -> 720,167
  (road_unknown city-1-loc-7 city-1-loc-4)
  (= (road-length city-1-loc-7 city-1-loc-4) 68)
  (= (plow-cost city-1-loc-7 city-1-loc-4) 500)
  ; 720,167 -> 1391,130
  (road_unknown city-1-loc-4 city-1-loc-7)
  (= (road-length city-1-loc-4 city-1-loc-7) 68)
  (= (plow-cost city-1-loc-4 city-1-loc-7) 500)
  ; 1391,130 -> 1084,833
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 77)
  (= (plow-cost city-1-loc-7 city-1-loc-5) 500)
  ; 1084,833 -> 1391,130
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 77)
  (= (plow-cost city-1-loc-5 city-1-loc-7) 500)
  ; 166,336 -> 464,1045
  (road_unknown city-1-loc-8 city-1-loc-2)
  (= (road-length city-1-loc-8 city-1-loc-2) 77)
  (= (plow-cost city-1-loc-8 city-1-loc-2) 500)
  ; 464,1045 -> 166,336
  (road_unknown city-1-loc-2 city-1-loc-8)
  (= (road-length city-1-loc-2 city-1-loc-8) 77)
  (= (plow-cost city-1-loc-2 city-1-loc-8) 500)
  ; 166,336 -> 720,167
  (road_unknown city-1-loc-8 city-1-loc-4)
  (= (road-length city-1-loc-8 city-1-loc-4) 58)
  (= (plow-cost city-1-loc-8 city-1-loc-4) 500)
  ; 720,167 -> 166,336
  (road_unknown city-1-loc-4 city-1-loc-8)
  (= (road-length city-1-loc-4 city-1-loc-8) 58)
  (= (plow-cost city-1-loc-4 city-1-loc-8) 500)
  ; 166,336 -> 1084,833
  (road_unknown city-1-loc-8 city-1-loc-5)
  (= (road-length city-1-loc-8 city-1-loc-5) 105)
  (= (plow-cost city-1-loc-8 city-1-loc-5) 500)
  ; 1084,833 -> 166,336
  (road_unknown city-1-loc-5 city-1-loc-8)
  (= (road-length city-1-loc-5 city-1-loc-8) 105)
  (= (plow-cost city-1-loc-5 city-1-loc-8) 500)
  (at truck-1 city-1-loc-7)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-6)
  (at package-2 city-1-loc-5)
  (at package-3 city-1-loc-6)
  (at package-4 city-1-loc-8)
  (at package-5 city-1-loc-4)
  (at package-6 city-1-loc-4)
 )
 (:goal (and
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-7)
  (at package-3 city-1-loc-8)
  (at package-4 city-1-loc-5)
  (at package-5 city-1-loc-1)
  (at package-6 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
