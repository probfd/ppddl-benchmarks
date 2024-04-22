; Canadian Transport sequential-1cities-8nodes-420size-8degree-420mindistance-1trucks-5packages-36069seed

(define (problem canadian-transport-sequential-1cities-8nodes-420size-8degree-420mindistance-1trucks-5packages-36069seed)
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
  ; 885,1020 -> 1083,326
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 73)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 420)
  ; 1083,326 -> 885,1020
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 73)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 420)
  ; 643,292 -> 1083,326
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 45)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 420)
  ; 1083,326 -> 643,292
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 45)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 420)
  ; 643,292 -> 885,1020
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 77)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 420)
  ; 885,1020 -> 643,292
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 77)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 420)
  ; 643,292 -> 32,410
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 63)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 420)
  ; 32,410 -> 643,292
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 63)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 420)
  ; 333,747 -> 1083,326
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 86)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 420)
  ; 1083,326 -> 333,747
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 86)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 420)
  ; 333,747 -> 885,1020
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 62)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 420)
  ; 885,1020 -> 333,747
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 62)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 420)
  ; 333,747 -> 32,410
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 46)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 420)
  ; 32,410 -> 333,747
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 46)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 420)
  ; 333,747 -> 643,292
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 56)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 420)
  ; 643,292 -> 333,747
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 56)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 420)
  ; 548,1414 -> 885,1020
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 52)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 420)
  ; 885,1020 -> 548,1414
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 52)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 420)
  ; 548,1414 -> 333,747
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 71)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 420)
  ; 333,747 -> 548,1414
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 71)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 420)
  ; 43,1409 -> 885,1020
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 93)
  (= (plow-cost city-1-loc-7 city-1-loc-2) 420)
  ; 885,1020 -> 43,1409
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 93)
  (= (plow-cost city-1-loc-2 city-1-loc-7) 420)
  ; 43,1409 -> 333,747
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 73)
  (= (plow-cost city-1-loc-7 city-1-loc-5) 420)
  ; 333,747 -> 43,1409
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 73)
  (= (plow-cost city-1-loc-5 city-1-loc-7) 420)
  ; 43,1409 -> 548,1414
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 51)
  (= (plow-cost city-1-loc-7 city-1-loc-6) 420)
  ; 548,1414 -> 43,1409
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 51)
  (= (plow-cost city-1-loc-6 city-1-loc-7) 420)
  ; 1360,1176 -> 1083,326
  (road_unknown city-1-loc-8 city-1-loc-1)
  (= (road-length city-1-loc-8 city-1-loc-1) 90)
  (= (plow-cost city-1-loc-8 city-1-loc-1) 420)
  ; 1083,326 -> 1360,1176
  (road_unknown city-1-loc-1 city-1-loc-8)
  (= (road-length city-1-loc-1 city-1-loc-8) 90)
  (= (plow-cost city-1-loc-1 city-1-loc-8) 420)
  ; 1360,1176 -> 885,1020
  (road_unknown city-1-loc-8 city-1-loc-2)
  (= (road-length city-1-loc-8 city-1-loc-2) 50)
  (= (plow-cost city-1-loc-8 city-1-loc-2) 420)
  ; 885,1020 -> 1360,1176
  (road_unknown city-1-loc-2 city-1-loc-8)
  (= (road-length city-1-loc-2 city-1-loc-8) 50)
  (= (plow-cost city-1-loc-2 city-1-loc-8) 420)
  ; 1360,1176 -> 548,1414
  (road_unknown city-1-loc-8 city-1-loc-6)
  (= (road-length city-1-loc-8 city-1-loc-6) 85)
  (= (plow-cost city-1-loc-8 city-1-loc-6) 420)
  ; 548,1414 -> 1360,1176
  (road_unknown city-1-loc-6 city-1-loc-8)
  (= (road-length city-1-loc-6 city-1-loc-8) 85)
  (= (plow-cost city-1-loc-6 city-1-loc-8) 420)
  (at truck-1 city-1-loc-8)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-3)
  (at package-5 city-1-loc-7)
 )
 (:goal (and
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-4)
  (at package-5 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
