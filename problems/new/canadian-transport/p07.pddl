; Canadian Transport sequential-1cities-5nodes-220size-5degree-220mindistance-1trucks-3packages-36069seed

(define (problem canadian-transport-sequential-1cities-5nodes-220size-5degree-220mindistance-1trucks-3packages-36069seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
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
  ; 28,451 -> 205,282
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 25)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 220)
  ; 205,282 -> 28,451
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 25)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 220)
  ; 423,474 -> 205,282
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 29)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 220)
  ; 205,282 -> 423,474
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 29)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 220)
  ; 410,196 -> 205,282
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 23)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 220)
  ; 205,282 -> 410,196
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 23)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 220)
  ; 410,196 -> 423,474
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 28)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 220)
  ; 423,474 -> 410,196
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 28)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 220)
  ; 38,11 -> 205,282
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 32)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 220)
  ; 205,282 -> 38,11
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 32)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 220)
  (at truck-1 city-1-loc-5)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-4)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
