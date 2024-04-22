; Canadian Transport sequential-1cities-4nodes-180size-4degree-180mindistance-1trucks-2packages-155seed

(define (problem canadian-transport-sequential-1cities-4nodes-180size-4degree-180mindistance-1trucks-2packages-155seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  truck-1 - vehicle
  package-1 - package
  package-2 - package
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
  ; 345,145 -> 376,384
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 25)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 180)
  ; 376,384 -> 345,145
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 25)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 180)
  ; 345,145 -> 116,282
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 27)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 180)
  ; 116,282 -> 345,145
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 27)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 180)
  ; 345,145 -> 204,14
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 20)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 180)
  ; 204,14 -> 345,145
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 20)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 180)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-2)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
