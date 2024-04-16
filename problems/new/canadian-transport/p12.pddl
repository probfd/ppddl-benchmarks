; Canadian Transport sequential-5cities-4nodes-100size-2degree-100mindistance-5trucks-5packages-2024seed

(define (problem canadian-transport-sequential-5cities-4nodes-100size-2degree-100mindistance-5trucks-5packages-2024seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-2-loc-4 - location
  city-3-loc-1 - location
  city-3-loc-2 - location
  city-3-loc-3 - location
  city-3-loc-4 - location
  city-4-loc-1 - location
  city-4-loc-2 - location
  city-4-loc-3 - location
  city-4-loc-4 - location
  city-5-loc-1 - location
  city-5-loc-2 - location
  city-5-loc-3 - location
  city-5-loc-4 - location
  truck-1 - vehicle
  truck-2 - vehicle
  truck-3 - vehicle
  truck-4 - vehicle
  truck-5 - vehicle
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
  ; 31,6 -> 138,16
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 11)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 138,16 -> 31,6
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 11)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 1,118 -> 82,179
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 11)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 100)
  ; 82,179 -> 1,118
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 11)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 100)
  ; 1,118 -> 31,6
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 12)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 100)
  ; 31,6 -> 1,118
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 12)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 100)
  ; 134,86 -> 20,96
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 12)
  (= (plow-cost city-2-loc-2 city-2-loc-1) 100)
  ; 20,96 -> 134,86
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 12)
  (= (plow-cost city-2-loc-1 city-2-loc-2) 100)
  ; 175,194 -> 134,86
  (road_unknown city-2-loc-4 city-2-loc-2)
  (= (road-length city-2-loc-4 city-2-loc-2) 12)
  (= (plow-cost city-2-loc-4 city-2-loc-2) 100)
  ; 134,86 -> 175,194
  (road_unknown city-2-loc-2 city-2-loc-4)
  (= (road-length city-2-loc-2 city-2-loc-4) 12)
  (= (plow-cost city-2-loc-2 city-2-loc-4) 100)
  ; 175,194 -> 67,205
  (road_unknown city-2-loc-4 city-2-loc-3)
  (= (road-length city-2-loc-4 city-2-loc-3) 11)
  (= (plow-cost city-2-loc-4 city-2-loc-3) 100)
  ; 67,205 -> 175,194
  (road_unknown city-2-loc-3 city-2-loc-4)
  (= (road-length city-2-loc-3 city-2-loc-4) 11)
  (= (plow-cost city-2-loc-3 city-2-loc-4) 100)
  ; 57,19 -> 86,145
  (road_unknown city-3-loc-2 city-3-loc-1)
  (= (road-length city-3-loc-2 city-3-loc-1) 13)
  (= (plow-cost city-3-loc-2 city-3-loc-1) 100)
  ; 86,145 -> 57,19
  (road_unknown city-3-loc-1 city-3-loc-2)
  (= (road-length city-3-loc-1 city-3-loc-2) 13)
  (= (plow-cost city-3-loc-1 city-3-loc-2) 100)
  ; 189,110 -> 86,145
  (road_unknown city-3-loc-4 city-3-loc-1)
  (= (road-length city-3-loc-4 city-3-loc-1) 11)
  (= (plow-cost city-3-loc-4 city-3-loc-1) 100)
  ; 86,145 -> 189,110
  (road_unknown city-3-loc-1 city-3-loc-4)
  (= (road-length city-3-loc-1 city-3-loc-4) 11)
  (= (plow-cost city-3-loc-1 city-3-loc-4) 100)
  ; 189,110 -> 222,207
  (road_unknown city-3-loc-4 city-3-loc-3)
  (= (road-length city-3-loc-4 city-3-loc-3) 11)
  (= (plow-cost city-3-loc-4 city-3-loc-3) 100)
  ; 222,207 -> 189,110
  (road_unknown city-3-loc-3 city-3-loc-4)
  (= (road-length city-3-loc-3 city-3-loc-4) 11)
  (= (plow-cost city-3-loc-3 city-3-loc-4) 100)
  ; 91,163 -> 196,151
  (road_unknown city-4-loc-2 city-4-loc-1)
  (= (road-length city-4-loc-2 city-4-loc-1) 11)
  (= (plow-cost city-4-loc-2 city-4-loc-1) 100)
  ; 196,151 -> 91,163
  (road_unknown city-4-loc-1 city-4-loc-2)
  (= (road-length city-4-loc-1 city-4-loc-2) 11)
  (= (plow-cost city-4-loc-1 city-4-loc-2) 100)
  ; 138,41 -> 196,151
  (road_unknown city-4-loc-3 city-4-loc-1)
  (= (road-length city-4-loc-3 city-4-loc-1) 13)
  (= (plow-cost city-4-loc-3 city-4-loc-1) 100)
  ; 196,151 -> 138,41
  (road_unknown city-4-loc-1 city-4-loc-3)
  (= (road-length city-4-loc-1 city-4-loc-3) 13)
  (= (plow-cost city-4-loc-1 city-4-loc-3) 100)
  ; 7,96 -> 91,163
  (road_unknown city-4-loc-4 city-4-loc-2)
  (= (road-length city-4-loc-4 city-4-loc-2) 11)
  (= (plow-cost city-4-loc-4 city-4-loc-2) 100)
  ; 91,163 -> 7,96
  (road_unknown city-4-loc-2 city-4-loc-4)
  (= (road-length city-4-loc-2 city-4-loc-4) 11)
  (= (plow-cost city-4-loc-2 city-4-loc-4) 100)
  ; 219,109 -> 119,78
  (road_unknown city-5-loc-2 city-5-loc-1)
  (= (road-length city-5-loc-2 city-5-loc-1) 11)
  (= (plow-cost city-5-loc-2 city-5-loc-1) 100)
  ; 119,78 -> 219,109
  (road_unknown city-5-loc-1 city-5-loc-2)
  (= (road-length city-5-loc-1 city-5-loc-2) 11)
  (= (plow-cost city-5-loc-1 city-5-loc-2) 100)
  ; 68,166 -> 119,78
  (road_unknown city-5-loc-3 city-5-loc-1)
  (= (road-length city-5-loc-3 city-5-loc-1) 11)
  (= (plow-cost city-5-loc-3 city-5-loc-1) 100)
  ; 119,78 -> 68,166
  (road_unknown city-5-loc-1 city-5-loc-3)
  (= (road-length city-5-loc-1 city-5-loc-3) 11)
  (= (plow-cost city-5-loc-1 city-5-loc-3) 100)
  ; 33,20 -> 119,78
  (road_unknown city-5-loc-4 city-5-loc-1)
  (= (road-length city-5-loc-4 city-5-loc-1) 11)
  (= (plow-cost city-5-loc-4 city-5-loc-1) 100)
  ; 119,78 -> 33,20
  (road_unknown city-5-loc-1 city-5-loc-4)
  (= (road-length city-5-loc-1 city-5-loc-4) 11)
  (= (plow-cost city-5-loc-1 city-5-loc-4) 100)
  (road_unknown city-1-loc-1 city-2-loc-1)
  (= (road-length city-1-loc-1 city-2-loc-1) 12)
  (= (plow-cost city-1-loc-1 city-2-loc-1) 100)
  (road_unknown city-2-loc-1 city-1-loc-1)
  (= (road-length city-2-loc-1 city-1-loc-1) 12)
  (= (plow-cost city-2-loc-1 city-1-loc-1) 100)
  (road_unknown city-1-loc-4 city-3-loc-2)
  (= (road-length city-1-loc-4 city-3-loc-2) 28)
  (= (plow-cost city-1-loc-4 city-3-loc-2) 100)
  (road_unknown city-3-loc-2 city-1-loc-4)
  (= (road-length city-3-loc-2 city-1-loc-4) 28)
  (= (plow-cost city-3-loc-2 city-1-loc-4) 100)
  (road_unknown city-1-loc-2 city-4-loc-4)
  (= (road-length city-1-loc-2 city-4-loc-4) 16)
  (= (plow-cost city-1-loc-2 city-4-loc-4) 100)
  (road_unknown city-4-loc-4 city-1-loc-2)
  (= (road-length city-4-loc-4 city-1-loc-2) 16)
  (= (plow-cost city-4-loc-4 city-1-loc-2) 100)
  (road_unknown city-1-loc-4 city-5-loc-4)
  (= (road-length city-1-loc-4 city-5-loc-4) 26)
  (= (plow-cost city-1-loc-4 city-5-loc-4) 100)
  (road_unknown city-5-loc-4 city-1-loc-4)
  (= (road-length city-5-loc-4 city-1-loc-4) 26)
  (= (plow-cost city-5-loc-4 city-1-loc-4) 100)
  (road_unknown city-2-loc-4 city-3-loc-4)
  (= (road-length city-2-loc-4 city-3-loc-4) 23)
  (= (plow-cost city-2-loc-4 city-3-loc-4) 100)
  (road_unknown city-3-loc-4 city-2-loc-4)
  (= (road-length city-3-loc-4 city-2-loc-4) 23)
  (= (plow-cost city-3-loc-4 city-2-loc-4) 100)
  (road_unknown city-2-loc-4 city-4-loc-4)
  (= (road-length city-2-loc-4 city-4-loc-4) 11)
  (= (plow-cost city-2-loc-4 city-4-loc-4) 100)
  (road_unknown city-4-loc-4 city-2-loc-4)
  (= (road-length city-4-loc-4 city-2-loc-4) 11)
  (= (plow-cost city-4-loc-4 city-2-loc-4) 100)
  (road_unknown city-2-loc-4 city-5-loc-4)
  (= (road-length city-2-loc-4 city-5-loc-4) 19)
  (= (plow-cost city-2-loc-4 city-5-loc-4) 100)
  (road_unknown city-5-loc-4 city-2-loc-4)
  (= (road-length city-5-loc-4 city-2-loc-4) 19)
  (= (plow-cost city-5-loc-4 city-2-loc-4) 100)
  (road_unknown city-3-loc-3 city-4-loc-4)
  (= (road-length city-3-loc-3 city-4-loc-4) 12)
  (= (plow-cost city-3-loc-3 city-4-loc-4) 100)
  (road_unknown city-4-loc-4 city-3-loc-3)
  (= (road-length city-4-loc-4 city-3-loc-3) 12)
  (= (plow-cost city-4-loc-4 city-3-loc-3) 100)
  (road_unknown city-3-loc-3 city-5-loc-3)
  (= (road-length city-3-loc-3 city-5-loc-3) 7)
  (= (plow-cost city-3-loc-3 city-5-loc-3) 100)
  (road_unknown city-5-loc-3 city-3-loc-3)
  (= (road-length city-5-loc-3 city-3-loc-3) 7)
  (= (plow-cost city-5-loc-3 city-3-loc-3) 100)
  (road_unknown city-4-loc-3 city-5-loc-4)
  (= (road-length city-4-loc-3 city-5-loc-4) 10)
  (= (plow-cost city-4-loc-3 city-5-loc-4) 100)
  (road_unknown city-5-loc-4 city-4-loc-3)
  (= (road-length city-5-loc-4 city-4-loc-3) 10)
  (= (plow-cost city-5-loc-4 city-4-loc-3) 100)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-2)
  (at truck-2 city-4-loc-1)
  (capacity truck-2 capacity-4)
  (at truck-3 city-1-loc-3)
  (capacity truck-3 capacity-2)
  (at truck-4 city-4-loc-3)
  (capacity truck-4 capacity-3)
  (at truck-5 city-2-loc-1)
  (capacity truck-5 capacity-4)
  (at package-1 city-1-loc-4)
  (at package-2 city-2-loc-1)
  (at package-3 city-2-loc-2)
  (at package-4 city-2-loc-4)
  (at package-5 city-5-loc-3)
 )
 (:goal (and
  (at package-1 city-5-loc-2)
  (at package-2 city-3-loc-1)
  (at package-3 city-5-loc-4)
  (at package-4 city-1-loc-4)
  (at package-5 city-5-loc-2)
 ))
 (:metric minimize (total-cost))
)
