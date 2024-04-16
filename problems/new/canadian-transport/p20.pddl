; Canadian Transport sequential-7cities-6nodes-100size-2degree-100mindistance-7trucks-7packages-2024seed

(define (problem canadian-transport-sequential-7cities-6nodes-100size-2degree-100mindistance-7trucks-7packages-2024seed)
 (:domain canadian-transport)
 (:objects
  city-1-loc-1 - location
  city-1-loc-2 - location
  city-1-loc-3 - location
  city-1-loc-4 - location
  city-1-loc-5 - location
  city-1-loc-6 - location
  city-2-loc-1 - location
  city-2-loc-2 - location
  city-2-loc-3 - location
  city-2-loc-4 - location
  city-2-loc-5 - location
  city-2-loc-6 - location
  city-3-loc-1 - location
  city-3-loc-2 - location
  city-3-loc-3 - location
  city-3-loc-4 - location
  city-3-loc-5 - location
  city-3-loc-6 - location
  city-4-loc-1 - location
  city-4-loc-2 - location
  city-4-loc-3 - location
  city-4-loc-4 - location
  city-4-loc-5 - location
  city-4-loc-6 - location
  city-5-loc-1 - location
  city-5-loc-2 - location
  city-5-loc-3 - location
  city-5-loc-4 - location
  city-5-loc-5 - location
  city-5-loc-6 - location
  city-6-loc-1 - location
  city-6-loc-2 - location
  city-6-loc-3 - location
  city-6-loc-4 - location
  city-6-loc-5 - location
  city-6-loc-6 - location
  city-7-loc-1 - location
  city-7-loc-2 - location
  city-7-loc-3 - location
  city-7-loc-4 - location
  city-7-loc-5 - location
  city-7-loc-6 - location
  truck-1 - vehicle
  truck-2 - vehicle
  truck-3 - vehicle
  truck-4 - vehicle
  truck-5 - vehicle
  truck-6 - vehicle
  truck-7 - vehicle
  package-1 - package
  package-2 - package
  package-3 - package
  package-4 - package
  package-5 - package
  package-6 - package
  package-7 - package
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
  ; 216,200 -> 324,118
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 14)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 100)
  ; 324,118 -> 216,200
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 14)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 100)
  ; 128,47 -> 21,117
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 13)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 100)
  ; 21,117 -> 128,47
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 13)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 100)
  ; 114,184 -> 21,117
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 12)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 100)
  ; 21,117 -> 114,184
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 12)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 100)
  ; 114,184 -> 216,200
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 11)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 100)
  ; 216,200 -> 114,184
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 11)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 100)
  ; 114,184 -> 128,47
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 14)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 100)
  ; 128,47 -> 114,184
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 14)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 100)
  ; 20,272 -> 114,184
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 13)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 100)
  ; 114,184 -> 20,272
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 13)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 100)
  ; 122,106 -> 260,85
  (road_unknown city-2-loc-2 city-2-loc-1)
  (= (road-length city-2-loc-2 city-2-loc-1) 14)
  (= (plow-cost city-2-loc-2 city-2-loc-1) 100)
  ; 260,85 -> 122,106
  (road_unknown city-2-loc-1 city-2-loc-2)
  (= (road-length city-2-loc-1 city-2-loc-2) 14)
  (= (plow-cost city-2-loc-1 city-2-loc-2) 100)
  ; 219,217 -> 260,85
  (road_unknown city-2-loc-3 city-2-loc-1)
  (= (road-length city-2-loc-3 city-2-loc-1) 14)
  (= (plow-cost city-2-loc-3 city-2-loc-1) 100)
  ; 260,85 -> 219,217
  (road_unknown city-2-loc-1 city-2-loc-3)
  (= (road-length city-2-loc-1 city-2-loc-3) 14)
  (= (plow-cost city-2-loc-1 city-2-loc-3) 100)
  ; 219,217 -> 122,106
  (road_unknown city-2-loc-3 city-2-loc-2)
  (= (road-length city-2-loc-3 city-2-loc-2) 15)
  (= (plow-cost city-2-loc-3 city-2-loc-2) 100)
  ; 122,106 -> 219,217
  (road_unknown city-2-loc-2 city-2-loc-3)
  (= (road-length city-2-loc-2 city-2-loc-3) 15)
  (= (plow-cost city-2-loc-2 city-2-loc-3) 100)
  ; 17,123 -> 122,106
  (road_unknown city-2-loc-4 city-2-loc-2)
  (= (road-length city-2-loc-4 city-2-loc-2) 11)
  (= (plow-cost city-2-loc-4 city-2-loc-2) 100)
  ; 122,106 -> 17,123
  (road_unknown city-2-loc-2 city-2-loc-4)
  (= (road-length city-2-loc-2 city-2-loc-4) 11)
  (= (plow-cost city-2-loc-2 city-2-loc-4) 100)
  ; 58,26 -> 122,106
  (road_unknown city-2-loc-5 city-2-loc-2)
  (= (road-length city-2-loc-5 city-2-loc-2) 11)
  (= (plow-cost city-2-loc-5 city-2-loc-2) 100)
  ; 122,106 -> 58,26
  (road_unknown city-2-loc-2 city-2-loc-5)
  (= (road-length city-2-loc-2 city-2-loc-5) 11)
  (= (plow-cost city-2-loc-2 city-2-loc-5) 100)
  ; 58,26 -> 17,123
  (road_unknown city-2-loc-5 city-2-loc-4)
  (= (road-length city-2-loc-5 city-2-loc-4) 11)
  (= (plow-cost city-2-loc-5 city-2-loc-4) 100)
  ; 17,123 -> 58,26
  (road_unknown city-2-loc-4 city-2-loc-5)
  (= (road-length city-2-loc-4 city-2-loc-5) 11)
  (= (plow-cost city-2-loc-4 city-2-loc-5) 100)
  ; 2,247 -> 17,123
  (road_unknown city-2-loc-6 city-2-loc-4)
  (= (road-length city-2-loc-6 city-2-loc-4) 13)
  (= (plow-cost city-2-loc-6 city-2-loc-4) 100)
  ; 17,123 -> 2,247
  (road_unknown city-2-loc-4 city-2-loc-6)
  (= (road-length city-2-loc-4 city-2-loc-6) 13)
  (= (plow-cost city-2-loc-4 city-2-loc-6) 100)
  ; 302,114 -> 261,229
  (road_unknown city-3-loc-3 city-3-loc-1)
  (= (road-length city-3-loc-3 city-3-loc-1) 13)
  (= (plow-cost city-3-loc-3 city-3-loc-1) 100)
  ; 261,229 -> 302,114
  (road_unknown city-3-loc-1 city-3-loc-3)
  (= (road-length city-3-loc-1 city-3-loc-3) 13)
  (= (plow-cost city-3-loc-1 city-3-loc-3) 100)
  ; 157,201 -> 261,229
  (road_unknown city-3-loc-5 city-3-loc-1)
  (= (road-length city-3-loc-5 city-3-loc-1) 11)
  (= (plow-cost city-3-loc-5 city-3-loc-1) 100)
  ; 261,229 -> 157,201
  (road_unknown city-3-loc-1 city-3-loc-5)
  (= (road-length city-3-loc-1 city-3-loc-5) 11)
  (= (plow-cost city-3-loc-1 city-3-loc-5) 100)
  ; 157,201 -> 19,220
  (road_unknown city-3-loc-5 city-3-loc-2)
  (= (road-length city-3-loc-5 city-3-loc-2) 14)
  (= (plow-cost city-3-loc-5 city-3-loc-2) 100)
  ; 19,220 -> 157,201
  (road_unknown city-3-loc-2 city-3-loc-5)
  (= (road-length city-3-loc-2 city-3-loc-5) 14)
  (= (plow-cost city-3-loc-2 city-3-loc-5) 100)
  ; 198,22 -> 302,114
  (road_unknown city-3-loc-6 city-3-loc-3)
  (= (road-length city-3-loc-6 city-3-loc-3) 14)
  (= (plow-cost city-3-loc-6 city-3-loc-3) 100)
  ; 302,114 -> 198,22
  (road_unknown city-3-loc-3 city-3-loc-6)
  (= (road-length city-3-loc-3 city-3-loc-6) 14)
  (= (plow-cost city-3-loc-3 city-3-loc-6) 100)
  ; 198,22 -> 84,61
  (road_unknown city-3-loc-6 city-3-loc-4)
  (= (road-length city-3-loc-6 city-3-loc-4) 12)
  (= (plow-cost city-3-loc-6 city-3-loc-4) 100)
  ; 84,61 -> 198,22
  (road_unknown city-3-loc-4 city-3-loc-6)
  (= (road-length city-3-loc-4 city-3-loc-6) 12)
  (= (plow-cost city-3-loc-4 city-3-loc-6) 100)
  ; 124,3 -> 90,122
  (road_unknown city-4-loc-2 city-4-loc-1)
  (= (road-length city-4-loc-2 city-4-loc-1) 13)
  (= (plow-cost city-4-loc-2 city-4-loc-1) 100)
  ; 90,122 -> 124,3
  (road_unknown city-4-loc-1 city-4-loc-2)
  (= (road-length city-4-loc-1 city-4-loc-2) 13)
  (= (plow-cost city-4-loc-1 city-4-loc-2) 100)
  ; 147,204 -> 90,122
  (road_unknown city-4-loc-3 city-4-loc-1)
  (= (road-length city-4-loc-3 city-4-loc-1) 10)
  (= (plow-cost city-4-loc-3 city-4-loc-1) 100)
  ; 90,122 -> 147,204
  (road_unknown city-4-loc-1 city-4-loc-3)
  (= (road-length city-4-loc-1 city-4-loc-3) 10)
  (= (plow-cost city-4-loc-1 city-4-loc-3) 100)
  ; 239,301 -> 147,204
  (road_unknown city-4-loc-4 city-4-loc-3)
  (= (road-length city-4-loc-4 city-4-loc-3) 14)
  (= (plow-cost city-4-loc-4 city-4-loc-3) 100)
  ; 147,204 -> 239,301
  (road_unknown city-4-loc-3 city-4-loc-4)
  (= (road-length city-4-loc-3 city-4-loc-4) 14)
  (= (plow-cost city-4-loc-3 city-4-loc-4) 100)
  ; 52,266 -> 147,204
  (road_unknown city-4-loc-5 city-4-loc-3)
  (= (road-length city-4-loc-5 city-4-loc-3) 12)
  (= (plow-cost city-4-loc-5 city-4-loc-3) 100)
  ; 147,204 -> 52,266
  (road_unknown city-4-loc-3 city-4-loc-5)
  (= (road-length city-4-loc-3 city-4-loc-5) 12)
  (= (plow-cost city-4-loc-3 city-4-loc-5) 100)
  ; 2,30 -> 90,122
  (road_unknown city-4-loc-6 city-4-loc-1)
  (= (road-length city-4-loc-6 city-4-loc-1) 13)
  (= (plow-cost city-4-loc-6 city-4-loc-1) 100)
  ; 90,122 -> 2,30
  (road_unknown city-4-loc-1 city-4-loc-6)
  (= (road-length city-4-loc-1 city-4-loc-6) 13)
  (= (plow-cost city-4-loc-1 city-4-loc-6) 100)
  ; 2,30 -> 124,3
  (road_unknown city-4-loc-6 city-4-loc-2)
  (= (road-length city-4-loc-6 city-4-loc-2) 13)
  (= (plow-cost city-4-loc-6 city-4-loc-2) 100)
  ; 124,3 -> 2,30
  (road_unknown city-4-loc-2 city-4-loc-6)
  (= (road-length city-4-loc-2 city-4-loc-6) 13)
  (= (plow-cost city-4-loc-2 city-4-loc-6) 100)
  ; 243,90 -> 281,183
  (road_unknown city-5-loc-3 city-5-loc-2)
  (= (road-length city-5-loc-3 city-5-loc-2) 10)
  (= (plow-cost city-5-loc-3 city-5-loc-2) 100)
  ; 281,183 -> 243,90
  (road_unknown city-5-loc-2 city-5-loc-3)
  (= (road-length city-5-loc-2 city-5-loc-3) 10)
  (= (plow-cost city-5-loc-2 city-5-loc-3) 100)
  ; 156,143 -> 127,260
  (road_unknown city-5-loc-4 city-5-loc-1)
  (= (road-length city-5-loc-4 city-5-loc-1) 13)
  (= (plow-cost city-5-loc-4 city-5-loc-1) 100)
  ; 127,260 -> 156,143
  (road_unknown city-5-loc-1 city-5-loc-4)
  (= (road-length city-5-loc-1 city-5-loc-4) 13)
  (= (plow-cost city-5-loc-1 city-5-loc-4) 100)
  ; 156,143 -> 281,183
  (road_unknown city-5-loc-4 city-5-loc-2)
  (= (road-length city-5-loc-4 city-5-loc-2) 14)
  (= (plow-cost city-5-loc-4 city-5-loc-2) 100)
  ; 281,183 -> 156,143
  (road_unknown city-5-loc-2 city-5-loc-4)
  (= (road-length city-5-loc-2 city-5-loc-4) 14)
  (= (plow-cost city-5-loc-2 city-5-loc-4) 100)
  ; 156,143 -> 243,90
  (road_unknown city-5-loc-4 city-5-loc-3)
  (= (road-length city-5-loc-4 city-5-loc-3) 11)
  (= (plow-cost city-5-loc-4 city-5-loc-3) 100)
  ; 243,90 -> 156,143
  (road_unknown city-5-loc-3 city-5-loc-4)
  (= (road-length city-5-loc-3 city-5-loc-4) 11)
  (= (plow-cost city-5-loc-3 city-5-loc-4) 100)
  ; 124,9 -> 243,90
  (road_unknown city-5-loc-5 city-5-loc-3)
  (= (road-length city-5-loc-5 city-5-loc-3) 15)
  (= (plow-cost city-5-loc-5 city-5-loc-3) 100)
  ; 243,90 -> 124,9
  (road_unknown city-5-loc-3 city-5-loc-5)
  (= (road-length city-5-loc-3 city-5-loc-5) 15)
  (= (plow-cost city-5-loc-3 city-5-loc-5) 100)
  ; 124,9 -> 156,143
  (road_unknown city-5-loc-5 city-5-loc-4)
  (= (road-length city-5-loc-5 city-5-loc-4) 14)
  (= (plow-cost city-5-loc-5 city-5-loc-4) 100)
  ; 156,143 -> 124,9
  (road_unknown city-5-loc-4 city-5-loc-5)
  (= (road-length city-5-loc-4 city-5-loc-5) 14)
  (= (plow-cost city-5-loc-4 city-5-loc-5) 100)
  ; 30,83 -> 156,143
  (road_unknown city-5-loc-6 city-5-loc-4)
  (= (road-length city-5-loc-6 city-5-loc-4) 14)
  (= (plow-cost city-5-loc-6 city-5-loc-4) 100)
  ; 156,143 -> 30,83
  (road_unknown city-5-loc-4 city-5-loc-6)
  (= (road-length city-5-loc-4 city-5-loc-6) 14)
  (= (plow-cost city-5-loc-4 city-5-loc-6) 100)
  ; 30,83 -> 124,9
  (road_unknown city-5-loc-6 city-5-loc-5)
  (= (road-length city-5-loc-6 city-5-loc-5) 12)
  (= (plow-cost city-5-loc-6 city-5-loc-5) 100)
  ; 124,9 -> 30,83
  (road_unknown city-5-loc-5 city-5-loc-6)
  (= (road-length city-5-loc-5 city-5-loc-6) 12)
  (= (plow-cost city-5-loc-5 city-5-loc-6) 100)
  ; 280,252 -> 329,128
  (road_unknown city-6-loc-3 city-6-loc-1)
  (= (road-length city-6-loc-3 city-6-loc-1) 14)
  (= (plow-cost city-6-loc-3 city-6-loc-1) 100)
  ; 329,128 -> 280,252
  (road_unknown city-6-loc-1 city-6-loc-3)
  (= (road-length city-6-loc-1 city-6-loc-3) 14)
  (= (plow-cost city-6-loc-1 city-6-loc-3) 100)
  ; 280,252 -> 179,290
  (road_unknown city-6-loc-3 city-6-loc-2)
  (= (road-length city-6-loc-3 city-6-loc-2) 11)
  (= (plow-cost city-6-loc-3 city-6-loc-2) 100)
  ; 179,290 -> 280,252
  (road_unknown city-6-loc-2 city-6-loc-3)
  (= (road-length city-6-loc-2 city-6-loc-3) 11)
  (= (plow-cost city-6-loc-2 city-6-loc-3) 100)
  ; 247,63 -> 329,128
  (road_unknown city-6-loc-5 city-6-loc-1)
  (= (road-length city-6-loc-5 city-6-loc-1) 11)
  (= (plow-cost city-6-loc-5 city-6-loc-1) 100)
  ; 329,128 -> 247,63
  (road_unknown city-6-loc-1 city-6-loc-5)
  (= (road-length city-6-loc-1 city-6-loc-5) 11)
  (= (plow-cost city-6-loc-1 city-6-loc-5) 100)
  ; 44,294 -> 179,290
  (road_unknown city-6-loc-6 city-6-loc-2)
  (= (road-length city-6-loc-6 city-6-loc-2) 14)
  (= (plow-cost city-6-loc-6 city-6-loc-2) 100)
  ; 179,290 -> 44,294
  (road_unknown city-6-loc-2 city-6-loc-6)
  (= (road-length city-6-loc-2 city-6-loc-6) 14)
  (= (plow-cost city-6-loc-2 city-6-loc-6) 100)
  ; 44,294 -> 26,166
  (road_unknown city-6-loc-6 city-6-loc-4)
  (= (road-length city-6-loc-6 city-6-loc-4) 13)
  (= (plow-cost city-6-loc-6 city-6-loc-4) 100)
  ; 26,166 -> 44,294
  (road_unknown city-6-loc-4 city-6-loc-6)
  (= (road-length city-6-loc-4 city-6-loc-6) 13)
  (= (plow-cost city-6-loc-4 city-6-loc-6) 100)
  ; 17,108 -> 113,35
  (road_unknown city-7-loc-3 city-7-loc-2)
  (= (road-length city-7-loc-3 city-7-loc-2) 13)
  (= (plow-cost city-7-loc-3 city-7-loc-2) 100)
  ; 113,35 -> 17,108
  (road_unknown city-7-loc-2 city-7-loc-3)
  (= (road-length city-7-loc-2 city-7-loc-3) 13)
  (= (plow-cost city-7-loc-2 city-7-loc-3) 100)
  ; 109,321 -> 183,227
  (road_unknown city-7-loc-4 city-7-loc-1)
  (= (road-length city-7-loc-4 city-7-loc-1) 12)
  (= (plow-cost city-7-loc-4 city-7-loc-1) 100)
  ; 183,227 -> 109,321
  (road_unknown city-7-loc-1 city-7-loc-4)
  (= (road-length city-7-loc-1 city-7-loc-4) 12)
  (= (plow-cost city-7-loc-1 city-7-loc-4) 100)
  ; 209,126 -> 183,227
  (road_unknown city-7-loc-5 city-7-loc-1)
  (= (road-length city-7-loc-5 city-7-loc-1) 11)
  (= (plow-cost city-7-loc-5 city-7-loc-1) 100)
  ; 183,227 -> 209,126
  (road_unknown city-7-loc-1 city-7-loc-5)
  (= (road-length city-7-loc-1 city-7-loc-5) 11)
  (= (plow-cost city-7-loc-1 city-7-loc-5) 100)
  ; 209,126 -> 113,35
  (road_unknown city-7-loc-5 city-7-loc-2)
  (= (road-length city-7-loc-5 city-7-loc-2) 14)
  (= (plow-cost city-7-loc-5 city-7-loc-2) 100)
  ; 113,35 -> 209,126
  (road_unknown city-7-loc-2 city-7-loc-5)
  (= (road-length city-7-loc-2 city-7-loc-5) 14)
  (= (plow-cost city-7-loc-2 city-7-loc-5) 100)
  ; 3,267 -> 109,321
  (road_unknown city-7-loc-6 city-7-loc-4)
  (= (road-length city-7-loc-6 city-7-loc-4) 12)
  (= (plow-cost city-7-loc-6 city-7-loc-4) 100)
  ; 109,321 -> 3,267
  (road_unknown city-7-loc-4 city-7-loc-6)
  (= (road-length city-7-loc-4 city-7-loc-6) 12)
  (= (plow-cost city-7-loc-4 city-7-loc-6) 100)
  (road_unknown city-1-loc-6 city-2-loc-6)
  (= (road-length city-1-loc-6 city-2-loc-6) 19)
  (= (plow-cost city-1-loc-6 city-2-loc-6) 100)
  (road_unknown city-2-loc-6 city-1-loc-6)
  (= (road-length city-2-loc-6 city-1-loc-6) 19)
  (= (plow-cost city-2-loc-6 city-1-loc-6) 100)
  (road_unknown city-1-loc-6 city-3-loc-6)
  (= (road-length city-1-loc-6 city-3-loc-6) 46)
  (= (plow-cost city-1-loc-6 city-3-loc-6) 100)
  (road_unknown city-3-loc-6 city-1-loc-6)
  (= (road-length city-3-loc-6 city-1-loc-6) 46)
  (= (plow-cost city-3-loc-6 city-1-loc-6) 100)
  (road_unknown city-1-loc-6 city-4-loc-6)
  (= (road-length city-1-loc-6 city-4-loc-6) 31)
  (= (plow-cost city-1-loc-6 city-4-loc-6) 100)
  (road_unknown city-4-loc-6 city-1-loc-6)
  (= (road-length city-4-loc-6 city-1-loc-6) 31)
  (= (plow-cost city-4-loc-6 city-1-loc-6) 100)
  (road_unknown city-1-loc-6 city-5-loc-6)
  (= (road-length city-1-loc-6 city-5-loc-6) 29)
  (= (plow-cost city-1-loc-6 city-5-loc-6) 100)
  (road_unknown city-5-loc-6 city-1-loc-6)
  (= (road-length city-5-loc-6 city-1-loc-6) 29)
  (= (plow-cost city-5-loc-6 city-1-loc-6) 100)
  (road_unknown city-1-loc-1 city-6-loc-5)
  (= (road-length city-1-loc-1 city-6-loc-5) 14)
  (= (plow-cost city-1-loc-1 city-6-loc-5) 100)
  (road_unknown city-6-loc-5 city-1-loc-1)
  (= (road-length city-6-loc-5 city-1-loc-1) 14)
  (= (plow-cost city-6-loc-5 city-1-loc-1) 100)
  (road_unknown city-1-loc-3 city-7-loc-3)
  (= (road-length city-1-loc-3 city-7-loc-3) 10)
  (= (plow-cost city-1-loc-3 city-7-loc-3) 100)
  (road_unknown city-7-loc-3 city-1-loc-3)
  (= (road-length city-7-loc-3 city-1-loc-3) 10)
  (= (plow-cost city-7-loc-3 city-1-loc-3) 100)
  (road_unknown city-2-loc-1 city-3-loc-4)
  (= (road-length city-2-loc-1 city-3-loc-4) 4)
  (= (plow-cost city-2-loc-1 city-3-loc-4) 100)
  (road_unknown city-3-loc-4 city-2-loc-1)
  (= (road-length city-3-loc-4 city-2-loc-1) 4)
  (= (plow-cost city-3-loc-4 city-2-loc-1) 100)
  (road_unknown city-2-loc-6 city-4-loc-6)
  (= (road-length city-2-loc-6 city-4-loc-6) 30)
  (= (plow-cost city-2-loc-6 city-4-loc-6) 100)
  (road_unknown city-4-loc-6 city-2-loc-6)
  (= (road-length city-4-loc-6 city-2-loc-6) 30)
  (= (plow-cost city-4-loc-6 city-2-loc-6) 100)
  (road_unknown city-2-loc-6 city-5-loc-6)
  (= (road-length city-2-loc-6 city-5-loc-6) 29)
  (= (plow-cost city-2-loc-6 city-5-loc-6) 100)
  (road_unknown city-5-loc-6 city-2-loc-6)
  (= (road-length city-5-loc-6 city-2-loc-6) 29)
  (= (plow-cost city-5-loc-6 city-2-loc-6) 100)
  (road_unknown city-2-loc-3 city-6-loc-4)
  (= (road-length city-2-loc-3 city-6-loc-4) 6)
  (= (plow-cost city-2-loc-3 city-6-loc-4) 100)
  (road_unknown city-6-loc-4 city-2-loc-3)
  (= (road-length city-6-loc-4 city-2-loc-3) 6)
  (= (plow-cost city-6-loc-4 city-2-loc-3) 100)
  (road_unknown city-2-loc-3 city-7-loc-3)
  (= (road-length city-2-loc-3 city-7-loc-3) 11)
  (= (plow-cost city-2-loc-3 city-7-loc-3) 100)
  (road_unknown city-7-loc-3 city-2-loc-3)
  (= (road-length city-7-loc-3 city-2-loc-3) 11)
  (= (plow-cost city-7-loc-3 city-2-loc-3) 100)
  (road_unknown city-3-loc-3 city-4-loc-1)
  (= (road-length city-3-loc-3 city-4-loc-1) 2)
  (= (plow-cost city-3-loc-3 city-4-loc-1) 100)
  (road_unknown city-4-loc-1 city-3-loc-3)
  (= (road-length city-4-loc-1 city-3-loc-3) 2)
  (= (plow-cost city-4-loc-1 city-3-loc-3) 100)
  (road_unknown city-3-loc-5 city-5-loc-6)
  (= (road-length city-3-loc-5 city-5-loc-6) 14)
  (= (plow-cost city-3-loc-5 city-5-loc-6) 100)
  (road_unknown city-5-loc-6 city-3-loc-5)
  (= (road-length city-5-loc-6 city-3-loc-5) 14)
  (= (plow-cost city-5-loc-6 city-3-loc-5) 100)
  (road_unknown city-3-loc-3 city-6-loc-5)
  (= (road-length city-3-loc-3 city-6-loc-5) 16)
  (= (plow-cost city-3-loc-3 city-6-loc-5) 100)
  (road_unknown city-6-loc-5 city-3-loc-3)
  (= (road-length city-6-loc-5 city-3-loc-3) 16)
  (= (plow-cost city-6-loc-5 city-3-loc-3) 100)
  (road_unknown city-3-loc-5 city-7-loc-3)
  (= (road-length city-3-loc-5 city-7-loc-3) 12)
  (= (plow-cost city-3-loc-5 city-7-loc-3) 100)
  (road_unknown city-7-loc-3 city-3-loc-5)
  (= (road-length city-7-loc-3 city-3-loc-5) 12)
  (= (plow-cost city-7-loc-3 city-3-loc-5) 100)
  (road_unknown city-4-loc-5 city-5-loc-6)
  (= (road-length city-4-loc-5 city-5-loc-6) 26)
  (= (plow-cost city-4-loc-5 city-5-loc-6) 100)
  (road_unknown city-5-loc-6 city-4-loc-5)
  (= (road-length city-5-loc-6 city-4-loc-5) 26)
  (= (plow-cost city-5-loc-6 city-4-loc-5) 100)
  (road_unknown city-4-loc-4 city-6-loc-6)
  (= (road-length city-4-loc-4 city-6-loc-6) 1)
  (= (plow-cost city-4-loc-4 city-6-loc-6) 100)
  (road_unknown city-6-loc-6 city-4-loc-4)
  (= (road-length city-6-loc-6 city-4-loc-4) 1)
  (= (plow-cost city-6-loc-6 city-4-loc-4) 100)
  (road_unknown city-4-loc-4 city-7-loc-6)
  (= (road-length city-4-loc-4 city-7-loc-6) 5)
  (= (plow-cost city-4-loc-4 city-7-loc-6) 100)
  (road_unknown city-7-loc-6 city-4-loc-4)
  (= (road-length city-7-loc-6 city-4-loc-4) 5)
  (= (plow-cost city-7-loc-6 city-4-loc-4) 100)
  (road_unknown city-5-loc-3 city-6-loc-5)
  (= (road-length city-5-loc-3 city-6-loc-5) 21)
  (= (plow-cost city-5-loc-3 city-6-loc-5) 100)
  (road_unknown city-6-loc-5 city-5-loc-3)
  (= (road-length city-6-loc-5 city-5-loc-3) 21)
  (= (plow-cost city-6-loc-5 city-5-loc-3) 100)
  (road_unknown city-5-loc-4 city-7-loc-3)
  (= (road-length city-5-loc-4 city-7-loc-3) 8)
  (= (plow-cost city-5-loc-4 city-7-loc-3) 100)
  (road_unknown city-7-loc-3 city-5-loc-4)
  (= (road-length city-7-loc-3 city-5-loc-4) 8)
  (= (plow-cost city-7-loc-3 city-5-loc-4) 100)
  (road_unknown city-6-loc-2 city-7-loc-6)
  (= (road-length city-6-loc-2 city-7-loc-6) 4)
  (= (plow-cost city-6-loc-2 city-7-loc-6) 100)
  (road_unknown city-7-loc-6 city-6-loc-2)
  (= (road-length city-7-loc-6 city-6-loc-2) 4)
  (= (plow-cost city-7-loc-6 city-6-loc-2) 100)
  (at truck-1 city-7-loc-6)
  (capacity truck-1 capacity-2)
  (at truck-2 city-1-loc-6)
  (capacity truck-2 capacity-3)
  (at truck-3 city-1-loc-5)
  (capacity truck-3 capacity-4)
  (at truck-4 city-3-loc-5)
  (capacity truck-4 capacity-2)
  (at truck-5 city-7-loc-3)
  (capacity truck-5 capacity-4)
  (at truck-6 city-2-loc-1)
  (capacity truck-6 capacity-4)
  (at truck-7 city-5-loc-5)
  (capacity truck-7 capacity-3)
  (at package-1 city-7-loc-4)
  (at package-2 city-7-loc-1)
  (at package-3 city-4-loc-3)
  (at package-4 city-2-loc-2)
  (at package-5 city-1-loc-1)
  (at package-6 city-5-loc-1)
  (at package-7 city-4-loc-6)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-2-loc-4)
  (at package-3 city-4-loc-4)
  (at package-4 city-1-loc-5)
  (at package-5 city-3-loc-1)
  (at package-6 city-1-loc-2)
  (at package-7 city-7-loc-4)
 ))
 (:metric minimize (total-cost))
)
