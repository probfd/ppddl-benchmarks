; Canadian Transport sequential-1cities-6nodes-340size-6degree-340mindistance-1trucks-4packages-36069seed

(define (problem canadian-transport-sequential-1cities-6nodes-340size-6degree-340mindistance-1trucks-4packages-36069seed)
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
  ; 437,37 -> 964,582
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 76)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 340)
  ; 964,582 -> 437,37
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 76)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 340)
  ; 588,1143 -> 964,582
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 68)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 340)
  ; 964,582 -> 588,1143
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 68)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 340)
  ; 148,1142 -> 588,1143
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 44)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 340)
  ; 588,1143 -> 148,1142
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 44)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 340)
  ; 290,394 -> 964,582
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 70)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 340)
  ; 964,582 -> 290,394
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 70)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 340)
  ; 290,394 -> 437,37
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 39)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 340)
  ; 437,37 -> 290,394
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 39)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 340)
  ; 290,394 -> 148,1142
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 77)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 340)
  ; 148,1142 -> 290,394
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 77)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 340)
  ; 287,762 -> 964,582
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 71)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 340)
  ; 964,582 -> 287,762
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 71)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 340)
  ; 287,762 -> 437,37
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 74)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 340)
  ; 437,37 -> 287,762
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 74)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 340)
  ; 287,762 -> 588,1143
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 49)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 340)
  ; 588,1143 -> 287,762
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 49)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 340)
  ; 287,762 -> 148,1142
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 41)
  (= (plow-cost city-1-loc-6 city-1-loc-4) 340)
  ; 148,1142 -> 287,762
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 41)
  (= (plow-cost city-1-loc-4 city-1-loc-6) 340)
  ; 287,762 -> 290,394
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 37)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 340)
  ; 290,394 -> 287,762
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 37)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 340)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-4)
  (at package-1 city-1-loc-4)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-3)
  (at package-4 city-1-loc-6)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-3)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
