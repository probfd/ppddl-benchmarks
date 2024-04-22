; Canadian Transport sequential-1cities-8nodes-420size-8degree-420mindistance-1trucks-6packages-15535seed

(define (problem canadian-transport-sequential-1cities-8nodes-420size-8degree-420mindistance-1trucks-6packages-15535seed)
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
  package-6 - package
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
  ; 718,1399 -> 1229,1330
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 52)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 420)
  ; 1229,1330 -> 718,1399
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 52)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 420)
  ; 718,1399 -> 259,655
  (road_unknown city-1-loc-3 city-1-loc-2)
  (= (road-length city-1-loc-3 city-1-loc-2) 88)
  (= (plow-cost city-1-loc-3 city-1-loc-2) 420)
  ; 259,655 -> 718,1399
  (road_unknown city-1-loc-2 city-1-loc-3)
  (= (road-length city-1-loc-2 city-1-loc-3) 88)
  (= (plow-cost city-1-loc-2 city-1-loc-3) 420)
  ; 316,1215 -> 1229,1330
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 92)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 420)
  ; 1229,1330 -> 316,1215
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 92)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 420)
  ; 316,1215 -> 259,655
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 57)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 420)
  ; 259,655 -> 316,1215
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 57)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 420)
  ; 316,1215 -> 718,1399
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 45)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 420)
  ; 718,1399 -> 316,1215
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 45)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 420)
  ; 682,31 -> 259,655
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 76)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 420)
  ; 259,655 -> 682,31
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 76)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 420)
  ; 66,23 -> 259,655
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 67)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 420)
  ; 259,655 -> 66,23
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 67)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 420)
  ; 66,23 -> 682,31
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 62)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 420)
  ; 682,31 -> 66,23
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 62)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 420)
  ; 1081,732 -> 1229,1330
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 62)
  (= (plow-cost city-1-loc-7 city-1-loc-1) 420)
  ; 1229,1330 -> 1081,732
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 62)
  (= (plow-cost city-1-loc-1 city-1-loc-7) 420)
  ; 1081,732 -> 259,655
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 83)
  (= (plow-cost city-1-loc-7 city-1-loc-2) 420)
  ; 259,655 -> 1081,732
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 83)
  (= (plow-cost city-1-loc-2 city-1-loc-7) 420)
  ; 1081,732 -> 718,1399
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 76)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 420)
  ; 718,1399 -> 1081,732
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 76)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 420)
  ; 1081,732 -> 316,1215
  (road_unknown city-1-loc-7 city-1-loc-4)
  (= (road-length city-1-loc-7 city-1-loc-4) 91)
  (= (plow-cost city-1-loc-7 city-1-loc-4) 420)
  ; 316,1215 -> 1081,732
  (road_unknown city-1-loc-4 city-1-loc-7)
  (= (road-length city-1-loc-4 city-1-loc-7) 91)
  (= (plow-cost city-1-loc-4 city-1-loc-7) 420)
  ; 1081,732 -> 682,31
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 81)
  (= (plow-cost city-1-loc-7 city-1-loc-5) 420)
  ; 682,31 -> 1081,732
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 81)
  (= (plow-cost city-1-loc-5 city-1-loc-7) 420)
  ; 697,914 -> 1229,1330
  (road_unknown city-1-loc-8 city-1-loc-1)
  (= (road-length city-1-loc-8 city-1-loc-1) 68)
  (= (plow-cost city-1-loc-8 city-1-loc-1) 420)
  ; 1229,1330 -> 697,914
  (road_unknown city-1-loc-1 city-1-loc-8)
  (= (road-length city-1-loc-1 city-1-loc-8) 68)
  (= (plow-cost city-1-loc-1 city-1-loc-8) 420)
  ; 697,914 -> 259,655
  (road_unknown city-1-loc-8 city-1-loc-2)
  (= (road-length city-1-loc-8 city-1-loc-2) 51)
  (= (plow-cost city-1-loc-8 city-1-loc-2) 420)
  ; 259,655 -> 697,914
  (road_unknown city-1-loc-2 city-1-loc-8)
  (= (road-length city-1-loc-2 city-1-loc-8) 51)
  (= (plow-cost city-1-loc-2 city-1-loc-8) 420)
  ; 697,914 -> 718,1399
  (road_unknown city-1-loc-8 city-1-loc-3)
  (= (road-length city-1-loc-8 city-1-loc-3) 49)
  (= (plow-cost city-1-loc-8 city-1-loc-3) 420)
  ; 718,1399 -> 697,914
  (road_unknown city-1-loc-3 city-1-loc-8)
  (= (road-length city-1-loc-3 city-1-loc-8) 49)
  (= (plow-cost city-1-loc-3 city-1-loc-8) 420)
  ; 697,914 -> 316,1215
  (road_unknown city-1-loc-8 city-1-loc-4)
  (= (road-length city-1-loc-8 city-1-loc-4) 49)
  (= (plow-cost city-1-loc-8 city-1-loc-4) 420)
  ; 316,1215 -> 697,914
  (road_unknown city-1-loc-4 city-1-loc-8)
  (= (road-length city-1-loc-4 city-1-loc-8) 49)
  (= (plow-cost city-1-loc-4 city-1-loc-8) 420)
  ; 697,914 -> 682,31
  (road_unknown city-1-loc-8 city-1-loc-5)
  (= (road-length city-1-loc-8 city-1-loc-5) 89)
  (= (plow-cost city-1-loc-8 city-1-loc-5) 420)
  ; 682,31 -> 697,914
  (road_unknown city-1-loc-5 city-1-loc-8)
  (= (road-length city-1-loc-5 city-1-loc-8) 89)
  (= (plow-cost city-1-loc-5 city-1-loc-8) 420)
  ; 697,914 -> 1081,732
  (road_unknown city-1-loc-8 city-1-loc-7)
  (= (road-length city-1-loc-8 city-1-loc-7) 43)
  (= (plow-cost city-1-loc-8 city-1-loc-7) 420)
  ; 1081,732 -> 697,914
  (road_unknown city-1-loc-7 city-1-loc-8)
  (= (road-length city-1-loc-7 city-1-loc-8) 43)
  (= (plow-cost city-1-loc-7 city-1-loc-8) 420)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-3)
  (at package-1 city-1-loc-7)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-4)
  (at package-4 city-1-loc-6)
  (at package-5 city-1-loc-5)
  (at package-6 city-1-loc-7)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-8)
  (at package-5 city-1-loc-1)
  (at package-6 city-1-loc-2)
 ))
 (:metric minimize (total-cost))
)
