; Canadian Transport sequential-1cities-4nodes-100size-4degree-100mindistance-1trucks-1packages-47144seed

(define (problem canadian-transport-sequential-1cities-4nodes-100size-4degree-100mindistance-1trucks-1packages-47144seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  truck-1 - vehicle
  package-1 - package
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
  ; 114,171 -> 3,95
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 14)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 100)
  ; 3,95 -> 114,171
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 14)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 100)
  ; 224,128 -> 114,171
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 12)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 100)
  ; 114,171 -> 224,128
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 12)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 100)
  ; 224,128 -> 182,14
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 13)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 100)
  ; 182,14 -> 224,128
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 13)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 100)
  (at truck-1 city-1-loc-2)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
