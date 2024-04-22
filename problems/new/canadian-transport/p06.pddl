; Canadian Transport sequential-1cities-5nodes-180size-5degree-180mindistance-1trucks-3packages-13566seed

(define (problem canadian-transport-sequential-1cities-5nodes-180size-5degree-180mindistance-1trucks-3packages-13566seed)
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
  ; 256,8 -> 135,168
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 21)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 180)
  ; 135,168 -> 256,8
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 21)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 180)
  ; 326,294 -> 135,168
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 23)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 180)
  ; 135,168 -> 326,294
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 23)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 180)
  ; 4,305 -> 135,168
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 19)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 180)
  ; 135,168 -> 4,305
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 19)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 180)
  ; 33,3 -> 135,168
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 20)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 180)
  ; 135,168 -> 33,3
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 20)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 180)
  ; 33,3 -> 256,8
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 23)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 180)
  ; 256,8 -> 33,3
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 23)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 180)
  (at truck-1 city-1-loc-1)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-5)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-5)
  (at package-3 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
