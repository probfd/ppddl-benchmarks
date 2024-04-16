; Canadian Transport sequential-6cities-5nodes-100size-2degree-100mindistance-6trucks-6packages-2024seed

(define (problem canadian-transport-sequential-6cities-5nodes-100size-2degree-100mindistance-6trucks-6packages-2024seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-2-loc-4 - location
  city-2-loc-5 - location
  city-3-loc-1 - location
  city-3-loc-2 - location
  city-3-loc-3 - location
  city-3-loc-4 - location
  city-3-loc-5 - location
  city-4-loc-1 - location
  city-4-loc-2 - location
  city-4-loc-3 - location
  city-4-loc-4 - location
  city-4-loc-5 - location
  city-5-loc-1 - location
  city-5-loc-2 - location
  city-5-loc-3 - location
  city-5-loc-4 - location
  city-5-loc-5 - location
  city-6-loc-1 - location
  city-6-loc-2 - location
  city-6-loc-3 - location
  city-6-loc-4 - location
  city-6-loc-5 - location
  truck-1 - vehicle
  truck-2 - vehicle
  truck-3 - vehicle
  truck-4 - vehicle
  truck-5 - vehicle
  truck-6 - vehicle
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
  ; 55,143 -> 170,157
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 12)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 170,157 -> 55,143
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 12)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 269,171 -> 170,157
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 10)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 100)
  ; 170,157 -> 269,171
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 10)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 100)
  ; 269,171 -> 264,26
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 15)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 100)
  ; 264,26 -> 269,171
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 15)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 100)
  ; 268,281 -> 269,171
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 11)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 100)
  ; 269,171 -> 268,281
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 11)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 100)
  ; 48,148 -> 173,257
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 17)
  (= (plow-cost city-2-loc-2 city-2-loc-1) 100)
  ; 173,257 -> 48,148
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 17)
  (= (plow-cost city-2-loc-1 city-2-loc-2) 100)
  ; 185,123 -> 173,257
  (road_unknown city-2-loc-4 city-2-loc-1)
  (= (road-length city-2-loc-4 city-2-loc-1) 14)
  (= (plow-cost city-2-loc-4 city-2-loc-1) 100)
  ; 173,257 -> 185,123
  (road_unknown city-2-loc-1 city-2-loc-4)
  (= (road-length city-2-loc-1 city-2-loc-4) 14)
  (= (plow-cost city-2-loc-1 city-2-loc-4) 100)
  ; 185,123 -> 48,148
  (road_unknown city-2-loc-4 city-2-loc-2)
  (= (road-length city-2-loc-4 city-2-loc-2) 14)
  (= (plow-cost city-2-loc-4 city-2-loc-2) 100)
  ; 48,148 -> 185,123
  (road_unknown city-2-loc-2 city-2-loc-4)
  (= (road-length city-2-loc-2 city-2-loc-4) 14)
  (= (plow-cost city-2-loc-2 city-2-loc-4) 100)
  ; 185,123 -> 308,40
  (road_unknown city-2-loc-4 city-2-loc-3)
  (= (road-length city-2-loc-4 city-2-loc-3) 15)
  (= (plow-cost city-2-loc-4 city-2-loc-3) 100)
  ; 308,40 -> 185,123
  (road_unknown city-2-loc-3 city-2-loc-4)
  (= (road-length city-2-loc-3 city-2-loc-4) 15)
  (= (plow-cost city-2-loc-3 city-2-loc-4) 100)
  ; 309,219 -> 173,257
  (road_unknown city-2-loc-5 city-2-loc-1)
  (= (road-length city-2-loc-5 city-2-loc-1) 15)
  (= (plow-cost city-2-loc-5 city-2-loc-1) 100)
  ; 173,257 -> 309,219
  (road_unknown city-2-loc-1 city-2-loc-5)
  (= (road-length city-2-loc-1 city-2-loc-5) 15)
  (= (plow-cost city-2-loc-1 city-2-loc-5) 100)
  ; 309,219 -> 185,123
  (road_unknown city-2-loc-5 city-2-loc-4)
  (= (road-length city-2-loc-5 city-2-loc-4) 16)
  (= (plow-cost city-2-loc-5 city-2-loc-4) 100)
  ; 185,123 -> 309,219
  (road_unknown city-2-loc-4 city-2-loc-5)
  (= (road-length city-2-loc-4 city-2-loc-5) 16)
  (= (plow-cost city-2-loc-4 city-2-loc-5) 100)
  ; 167,188 -> 112,302
  (road_unknown city-3-loc-2 city-3-loc-1)
  (= (road-length city-3-loc-2 city-3-loc-1) 13)
  (= (plow-cost city-3-loc-2 city-3-loc-1) 100)
  ; 112,302 -> 167,188
  (road_unknown city-3-loc-1 city-3-loc-2)
  (= (road-length city-3-loc-1 city-3-loc-2) 13)
  (= (plow-cost city-3-loc-1 city-3-loc-2) 100)
  ; 13,250 -> 112,302
  (road_unknown city-3-loc-3 city-3-loc-1)
  (= (road-length city-3-loc-3 city-3-loc-1) 12)
  (= (plow-cost city-3-loc-3 city-3-loc-1) 100)
  ; 112,302 -> 13,250
  (road_unknown city-3-loc-1 city-3-loc-3)
  (= (road-length city-3-loc-1 city-3-loc-3) 12)
  (= (plow-cost city-3-loc-1 city-3-loc-3) 100)
  ; 267,200 -> 167,188
  (road_unknown city-3-loc-4 city-3-loc-2)
  (= (road-length city-3-loc-4 city-3-loc-2) 11)
  (= (plow-cost city-3-loc-4 city-3-loc-2) 100)
  ; 167,188 -> 267,200
  (road_unknown city-3-loc-2 city-3-loc-4)
  (= (road-length city-3-loc-2 city-3-loc-4) 11)
  (= (plow-cost city-3-loc-2 city-3-loc-4) 100)
  ; 314,112 -> 267,200
  (road_unknown city-3-loc-5 city-3-loc-4)
  (= (road-length city-3-loc-5 city-3-loc-4) 10)
  (= (plow-cost city-3-loc-5 city-3-loc-4) 100)
  ; 267,200 -> 314,112
  (road_unknown city-3-loc-4 city-3-loc-5)
  (= (road-length city-3-loc-4 city-3-loc-5) 10)
  (= (plow-cost city-3-loc-4 city-3-loc-5) 100)
  ; 186,180 -> 183,59
  (road_unknown city-4-loc-2 city-4-loc-1)
  (= (road-length city-4-loc-2 city-4-loc-1) 13)
  (= (plow-cost city-4-loc-2 city-4-loc-1) 100)
  ; 183,59 -> 186,180
  (road_unknown city-4-loc-1 city-4-loc-2)
  (= (road-length city-4-loc-1 city-4-loc-2) 13)
  (= (plow-cost city-4-loc-1 city-4-loc-2) 100)
  ; 50,68 -> 183,59
  (road_unknown city-4-loc-3 city-4-loc-1)
  (= (road-length city-4-loc-3 city-4-loc-1) 14)
  (= (plow-cost city-4-loc-3 city-4-loc-1) 100)
  ; 183,59 -> 50,68
  (road_unknown city-4-loc-1 city-4-loc-3)
  (= (road-length city-4-loc-1 city-4-loc-3) 14)
  (= (plow-cost city-4-loc-1 city-4-loc-3) 100)
  ; 181,292 -> 186,180
  (road_unknown city-4-loc-4 city-4-loc-2)
  (= (road-length city-4-loc-4 city-4-loc-2) 12)
  (= (plow-cost city-4-loc-4 city-4-loc-2) 100)
  ; 186,180 -> 181,292
  (road_unknown city-4-loc-2 city-4-loc-4)
  (= (road-length city-4-loc-2 city-4-loc-4) 12)
  (= (plow-cost city-4-loc-2 city-4-loc-4) 100)
  ; 311,108 -> 183,59
  (road_unknown city-4-loc-5 city-4-loc-1)
  (= (road-length city-4-loc-5 city-4-loc-1) 14)
  (= (plow-cost city-4-loc-5 city-4-loc-1) 100)
  ; 183,59 -> 311,108
  (road_unknown city-4-loc-1 city-4-loc-5)
  (= (road-length city-4-loc-1 city-4-loc-5) 14)
  (= (plow-cost city-4-loc-1 city-4-loc-5) 100)
  ; 311,108 -> 186,180
  (road_unknown city-4-loc-5 city-4-loc-2)
  (= (road-length city-4-loc-5 city-4-loc-2) 15)
  (= (plow-cost city-4-loc-5 city-4-loc-2) 100)
  ; 186,180 -> 311,108
  (road_unknown city-4-loc-2 city-4-loc-5)
  (= (road-length city-4-loc-2 city-4-loc-5) 15)
  (= (plow-cost city-4-loc-2 city-4-loc-5) 100)
  ; 143,112 -> 135,2
  (road_unknown city-5-loc-3 city-5-loc-2)
  (= (road-length city-5-loc-3 city-5-loc-2) 11)
  (= (plow-cost city-5-loc-3 city-5-loc-2) 100)
  ; 135,2 -> 143,112
  (road_unknown city-5-loc-2 city-5-loc-3)
  (= (road-length city-5-loc-2 city-5-loc-3) 11)
  (= (plow-cost city-5-loc-2 city-5-loc-3) 100)
  ; 15,166 -> 143,112
  (road_unknown city-5-loc-4 city-5-loc-3)
  (= (road-length city-5-loc-4 city-5-loc-3) 14)
  (= (plow-cost city-5-loc-4 city-5-loc-3) 100)
  ; 143,112 -> 15,166
  (road_unknown city-5-loc-3 city-5-loc-4)
  (= (road-length city-5-loc-3 city-5-loc-4) 14)
  (= (plow-cost city-5-loc-3 city-5-loc-4) 100)
  ; 231,190 -> 156,261
  (road_unknown city-5-loc-5 city-5-loc-1)
  (= (road-length city-5-loc-5 city-5-loc-1) 11)
  (= (plow-cost city-5-loc-5 city-5-loc-1) 100)
  ; 156,261 -> 231,190
  (road_unknown city-5-loc-1 city-5-loc-5)
  (= (road-length city-5-loc-1 city-5-loc-5) 11)
  (= (plow-cost city-5-loc-1 city-5-loc-5) 100)
  ; 231,190 -> 143,112
  (road_unknown city-5-loc-5 city-5-loc-3)
  (= (road-length city-5-loc-5 city-5-loc-3) 12)
  (= (plow-cost city-5-loc-5 city-5-loc-3) 100)
  ; 143,112 -> 231,190
  (road_unknown city-5-loc-3 city-5-loc-5)
  (= (road-length city-5-loc-3 city-5-loc-5) 12)
  (= (plow-cost city-5-loc-3 city-5-loc-5) 100)
  ; 306,23 -> 234,111
  (road_unknown city-6-loc-2 city-6-loc-1)
  (= (road-length city-6-loc-2 city-6-loc-1) 12)
  (= (plow-cost city-6-loc-2 city-6-loc-1) 100)
  ; 234,111 -> 306,23
  (road_unknown city-6-loc-1 city-6-loc-2)
  (= (road-length city-6-loc-1 city-6-loc-2) 12)
  (= (plow-cost city-6-loc-1 city-6-loc-2) 100)
  ; 327,237 -> 234,111
  (road_unknown city-6-loc-3 city-6-loc-1)
  (= (road-length city-6-loc-3 city-6-loc-1) 16)
  (= (plow-cost city-6-loc-3 city-6-loc-1) 100)
  ; 234,111 -> 327,237
  (road_unknown city-6-loc-1 city-6-loc-3)
  (= (road-length city-6-loc-1 city-6-loc-3) 16)
  (= (plow-cost city-6-loc-1 city-6-loc-3) 100)
  ; 214,298 -> 327,237
  (road_unknown city-6-loc-5 city-6-loc-3)
  (= (road-length city-6-loc-5 city-6-loc-3) 13)
  (= (plow-cost city-6-loc-5 city-6-loc-3) 100)
  ; 327,237 -> 214,298
  (road_unknown city-6-loc-3 city-6-loc-5)
  (= (road-length city-6-loc-3 city-6-loc-5) 13)
  (= (plow-cost city-6-loc-3 city-6-loc-5) 100)
  ; 214,298 -> 83,273
  (road_unknown city-6-loc-5 city-6-loc-4)
  (= (road-length city-6-loc-5 city-6-loc-4) 14)
  (= (plow-cost city-6-loc-5 city-6-loc-4) 100)
  ; 83,273 -> 214,298
  (road_unknown city-6-loc-4 city-6-loc-5)
  (= (road-length city-6-loc-4 city-6-loc-5) 14)
  (= (plow-cost city-6-loc-4 city-6-loc-5) 100)
  (road_unknown city-1-loc-5 city-2-loc-4)
  (= (road-length city-1-loc-5 city-2-loc-4) 20)
  (= (plow-cost city-1-loc-5 city-2-loc-4) 100)
  (road_unknown city-2-loc-4 city-1-loc-5)
  (= (road-length city-2-loc-4 city-1-loc-5) 20)
  (= (plow-cost city-2-loc-4 city-1-loc-5) 100)
  (road_unknown city-1-loc-5 city-3-loc-1)
  (= (road-length city-1-loc-5 city-3-loc-1) 5)
  (= (plow-cost city-1-loc-5 city-3-loc-1) 100)
  (road_unknown city-3-loc-1 city-1-loc-5)
  (= (road-length city-3-loc-1 city-1-loc-5) 5)
  (= (plow-cost city-3-loc-1 city-1-loc-5) 100)
  (road_unknown city-1-loc-5 city-4-loc-4)
  (= (road-length city-1-loc-5 city-4-loc-4) 12)
  (= (plow-cost city-1-loc-5 city-4-loc-4) 100)
  (road_unknown city-4-loc-4 city-1-loc-5)
  (= (road-length city-4-loc-4 city-1-loc-5) 12)
  (= (plow-cost city-4-loc-4 city-1-loc-5) 100)
  (road_unknown city-1-loc-5 city-5-loc-5)
  (= (road-length city-1-loc-5 city-5-loc-5) 19)
  (= (plow-cost city-1-loc-5 city-5-loc-5) 100)
  (road_unknown city-5-loc-5 city-1-loc-5)
  (= (road-length city-5-loc-5 city-1-loc-5) 19)
  (= (plow-cost city-5-loc-5 city-1-loc-5) 100)
  (road_unknown city-1-loc-5 city-6-loc-4)
  (= (road-length city-1-loc-5 city-6-loc-4) 2)
  (= (plow-cost city-1-loc-5 city-6-loc-4) 100)
  (road_unknown city-6-loc-4 city-1-loc-5)
  (= (road-length city-6-loc-4 city-1-loc-5) 2)
  (= (plow-cost city-6-loc-4 city-1-loc-5) 100)
  (road_unknown city-2-loc-5 city-3-loc-5)
  (= (road-length city-2-loc-5 city-3-loc-5) 24)
  (= (plow-cost city-2-loc-5 city-3-loc-5) 100)
  (road_unknown city-3-loc-5 city-2-loc-5)
  (= (road-length city-3-loc-5 city-2-loc-5) 24)
  (= (plow-cost city-3-loc-5 city-2-loc-5) 100)
  (road_unknown city-2-loc-5 city-4-loc-2)
  (= (road-length city-2-loc-5 city-4-loc-2) 9)
  (= (plow-cost city-2-loc-5 city-4-loc-2) 100)
  (road_unknown city-4-loc-2 city-2-loc-5)
  (= (road-length city-4-loc-2 city-2-loc-5) 9)
  (= (plow-cost city-4-loc-2 city-2-loc-5) 100)
  (road_unknown city-2-loc-5 city-5-loc-3)
  (= (road-length city-2-loc-5 city-5-loc-3) 12)
  (= (plow-cost city-2-loc-5 city-5-loc-3) 100)
  (road_unknown city-5-loc-3 city-2-loc-5)
  (= (road-length city-5-loc-3 city-2-loc-5) 12)
  (= (plow-cost city-5-loc-3 city-2-loc-5) 100)
  (road_unknown city-2-loc-5 city-6-loc-3)
  (= (road-length city-2-loc-5 city-6-loc-3) 22)
  (= (plow-cost city-2-loc-5 city-6-loc-3) 100)
  (road_unknown city-6-loc-3 city-2-loc-5)
  (= (road-length city-6-loc-3 city-2-loc-5) 22)
  (= (plow-cost city-6-loc-3 city-2-loc-5) 100)
  (road_unknown city-3-loc-4 city-4-loc-2)
  (= (road-length city-3-loc-4 city-4-loc-2) 13)
  (= (plow-cost city-3-loc-4 city-4-loc-2) 100)
  (road_unknown city-4-loc-2 city-3-loc-4)
  (= (road-length city-4-loc-2 city-3-loc-4) 13)
  (= (plow-cost city-4-loc-2 city-3-loc-4) 100)
  (road_unknown city-3-loc-4 city-5-loc-3)
  (= (road-length city-3-loc-4 city-5-loc-3) 12)
  (= (plow-cost city-3-loc-4 city-5-loc-3) 100)
  (road_unknown city-5-loc-3 city-3-loc-4)
  (= (road-length city-5-loc-3 city-3-loc-4) 12)
  (= (plow-cost city-5-loc-3 city-3-loc-4) 100)
  (road_unknown city-3-loc-5 city-6-loc-1)
  (= (road-length city-3-loc-5 city-6-loc-1) 13)
  (= (plow-cost city-3-loc-5 city-6-loc-1) 100)
  (road_unknown city-6-loc-1 city-3-loc-5)
  (= (road-length city-6-loc-1 city-3-loc-5) 13)
  (= (plow-cost city-6-loc-1 city-3-loc-5) 100)
  (road_unknown city-4-loc-5 city-5-loc-2)
  (= (road-length city-4-loc-5 city-5-loc-2) 11)
  (= (plow-cost city-4-loc-5 city-5-loc-2) 100)
  (road_unknown city-5-loc-2 city-4-loc-5)
  (= (road-length city-5-loc-2 city-4-loc-5) 11)
  (= (plow-cost city-5-loc-2 city-4-loc-5) 100)
  (road_unknown city-4-loc-2 city-6-loc-4)
  (= (road-length city-4-loc-2 city-6-loc-4) 14)
  (= (plow-cost city-4-loc-2 city-6-loc-4) 100)
  (road_unknown city-6-loc-4 city-4-loc-2)
  (= (road-length city-6-loc-4 city-4-loc-2) 14)
  (= (plow-cost city-6-loc-4 city-4-loc-2) 100)
  (road_unknown city-5-loc-1 city-6-loc-4)
  (= (road-length city-5-loc-1 city-6-loc-4) 13)
  (= (plow-cost city-5-loc-1 city-6-loc-4) 100)
  (road_unknown city-6-loc-4 city-5-loc-1)
  (= (road-length city-6-loc-4 city-5-loc-1) 13)
  (= (plow-cost city-6-loc-4 city-5-loc-1) 100)
  (at truck-1 city-5-loc-4)
  (capacity truck-1 capacity-3)
  (at truck-2 city-2-loc-5)
  (capacity truck-2 capacity-3)
  (at truck-3 city-3-loc-3)
  (capacity truck-3 capacity-4)
  (at truck-4 city-5-loc-3)
  (capacity truck-4 capacity-2)
  (at truck-5 city-2-loc-2)
  (capacity truck-5 capacity-4)
  (at truck-6 city-4-loc-1)
  (capacity truck-6 capacity-4)
  (at package-1 city-6-loc-4)
  (at package-2 city-5-loc-3)
  (at package-3 city-6-loc-4)
  (at package-4 city-3-loc-4)
  (at package-5 city-1-loc-1)
  (at package-6 city-4-loc-3)
 )
 (:goal (and
  (at package-1 city-1-loc-1)
  (at package-2 city-4-loc-4)
  (at package-3 city-4-loc-5)
  (at package-4 city-4-loc-4)
  (at package-5 city-3-loc-5)
  (at package-6 city-3-loc-2)
 ))
 (:metric minimize (total-cost))
)
