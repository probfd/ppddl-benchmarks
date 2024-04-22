; Canadian Transport sequential-1cities-6nodes-260size-6degree-260mindistance-1trucks-3packages-50961seed

(define (problem canadian-transport-sequential-1cities-6nodes-260size-6degree-260mindistance-1trucks-3packages-50961seed)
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
  ; 3,539 -> 350,448
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 36)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 260)
  ; 350,448 -> 3,539
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 36)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 260)
  ; 326,166 -> 350,448
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 29)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 260)
  ; 350,448 -> 326,166
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 29)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 260)
  ; 80,69 -> 326,166
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 27)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 260)
  ; 326,166 -> 80,69
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 27)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 260)
  ; 559,293 -> 350,448
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 26)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 260)
  ; 350,448 -> 559,293
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 26)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 260)
  ; 559,293 -> 326,166
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 27)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 260)
  ; 326,166 -> 559,293
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 27)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 260)
  ; 576,34 -> 326,166
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 29)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 260)
  ; 326,166 -> 576,34
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 29)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 260)
  ; 576,34 -> 559,293
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 26)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 260)
  ; 559,293 -> 576,34
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 26)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 260)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-5)
  (at package-3 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
