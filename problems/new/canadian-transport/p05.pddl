; Canadian Transport sequential-1cities-5nodes-180size-5degree-180mindistance-1trucks-2packages-5091seed

(define (problem canadian-transport-sequential-1cities-5nodes-180size-5degree-180mindistance-1trucks-2packages-5091seed)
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
  ; 197,25 -> 318,258
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 27)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 180)
  ; 318,258 -> 197,25
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 27)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 180)
  ; 77,196 -> 318,258
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 25)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 180)
  ; 318,258 -> 77,196
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 25)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 180)
  ; 77,196 -> 197,25
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 21)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 180)
  ; 197,25 -> 77,196
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 21)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 180)
  ; 127,387 -> 318,258
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 23)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 180)
  ; 318,258 -> 127,387
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 23)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 180)
  ; 127,387 -> 77,196
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 20)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 180)
  ; 77,196 -> 127,387
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 20)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 180)
  ; 396,30 -> 318,258
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 25)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 180)
  ; 318,258 -> 396,30
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 25)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 180)
  ; 396,30 -> 197,25
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 20)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 180)
  ; 197,25 -> 396,30
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 20)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 180)
  (at truck-1 city-1-loc-5)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-1)
 )
 (:goal (and
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-3)
 ))
 (:metric minimize (total-cost))
)
