; Canadian Transport sequential-1cities-6nodes-300size-6degree-300mindistance-1trucks-4packages-4seed

(define (problem canadian-transport-sequential-1cities-6nodes-300size-6degree-300mindistance-1trucks-4packages-4seed)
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
  ; 233,829 -> 583,784
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 36)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 300)
  ; 583,784 -> 233,829
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 36)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 300)
  ; 97,553 -> 360,131
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 50)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 300)
  ; 360,131 -> 97,553
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 50)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 300)
  ; 97,553 -> 583,784
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 54)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 300)
  ; 583,784 -> 97,553
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 54)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 300)
  ; 97,553 -> 233,829
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 31)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 300)
  ; 233,829 -> 97,553
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 31)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 300)
  ; 825,525 -> 360,131
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 61)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 300)
  ; 360,131 -> 825,525
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 61)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 300)
  ; 825,525 -> 583,784
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 36)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 300)
  ; 583,784 -> 825,525
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 36)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 300)
  ; 825,525 -> 233,829
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 67)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 300)
  ; 233,829 -> 825,525
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 67)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 300)
  ; 757,186 -> 360,131
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 41)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 300)
  ; 360,131 -> 757,186
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 41)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 300)
  ; 757,186 -> 583,784
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 63)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 300)
  ; 583,784 -> 757,186
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 63)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 300)
  ; 757,186 -> 825,525
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 35)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 300)
  ; 825,525 -> 757,186
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 35)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 300)
  (at truck-1 city-1-loc-6)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-6)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-3)
  (at package-4 city-1-loc-3)
 )
 (:goal (and
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-2)
  (at package-4 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
