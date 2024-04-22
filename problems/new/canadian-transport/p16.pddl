; Canadian Transport sequential-1cities-7nodes-420size-7degree-420mindistance-1trucks-5packages-4714seed

(define (problem canadian-transport-sequential-1cities-7nodes-420size-7degree-420mindistance-1trucks-5packages-4714seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-1-loc-7 - location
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
  ; 642,598 -> 1214,662
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 58)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 420)
  ; 1214,662 -> 642,598
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 58)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 420)
  ; 642,598 -> 381,1268
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 72)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 420)
  ; 381,1268 -> 642,598
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 72)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 420)
  ; 802,1074 -> 1214,662
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 59)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 420)
  ; 1214,662 -> 802,1074
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 59)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 420)
  ; 802,1074 -> 381,1268
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 47)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 420)
  ; 381,1268 -> 802,1074
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 47)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 420)
  ; 802,1074 -> 642,598
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 51)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 420)
  ; 642,598 -> 802,1074
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 51)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 420)
  ; 875,9 -> 1214,662
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 74)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 420)
  ; 1214,662 -> 875,9
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 74)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 420)
  ; 875,9 -> 642,598
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 64)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 420)
  ; 642,598 -> 875,9
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 64)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 420)
  ; 206,316 -> 642,598
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 52)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 420)
  ; 642,598 -> 206,316
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 52)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 420)
  ; 206,316 -> 875,9
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 74)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 420)
  ; 875,9 -> 206,316
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 74)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 420)
  ; 1352,221 -> 1214,662
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 47)
  (= (plow-cost city-1-loc-7 city-1-loc-1) 420)
  ; 1214,662 -> 1352,221
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 47)
  (= (plow-cost city-1-loc-1 city-1-loc-7) 420)
  ; 1352,221 -> 642,598
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 81)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 420)
  ; 642,598 -> 1352,221
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 81)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 420)
  ; 1352,221 -> 875,9
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 53)
  (= (plow-cost city-1-loc-7 city-1-loc-5) 420)
  ; 875,9 -> 1352,221
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 53)
  (= (plow-cost city-1-loc-5 city-1-loc-7) 420)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-2)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-1)
  (at package-5 city-1-loc-3)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-6)
  (at package-3 city-1-loc-7)
  (at package-4 city-1-loc-3)
  (at package-5 city-1-loc-4)
 ))
 (:metric minimize (total-cost))
)
