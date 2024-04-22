; Canadian Transport sequential-1cities-7nodes-380size-7degree-380mindistance-1trucks-5packages-34477seed

(define (problem canadian-transport-sequential-1cities-7nodes-380size-7degree-380mindistance-1trucks-5packages-34477seed)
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
  ; 1146,379 -> 807,1050
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 76)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 380)
  ; 807,1050 -> 1146,379
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 76)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 380)
  ; 320,1195 -> 807,1050
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 51)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 380)
  ; 807,1050 -> 320,1195
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 51)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 380)
  ; 1218,958 -> 807,1050
  (road_unknown city-1-loc-4 city-1-loc-1)
  (= (road-length city-1-loc-4 city-1-loc-1) 43)
  (= (plow-cost city-1-loc-4 city-1-loc-1) 380)
  ; 807,1050 -> 1218,958
  (road_unknown city-1-loc-1 city-1-loc-4)
  (= (road-length city-1-loc-1 city-1-loc-4) 43)
  (= (plow-cost city-1-loc-1 city-1-loc-4) 380)
  ; 1218,958 -> 1146,379
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 59)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 380)
  ; 1146,379 -> 1218,958
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 59)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 380)
  ; 758,466 -> 807,1050
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 59)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 380)
  ; 807,1050 -> 758,466
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 59)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 380)
  ; 758,466 -> 1146,379
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 40)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 380)
  ; 1146,379 -> 758,466
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 40)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 380)
  ; 758,466 -> 320,1195
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 85)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 380)
  ; 320,1195 -> 758,466
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 85)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 380)
  ; 758,466 -> 1218,958
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 68)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 380)
  ; 1218,958 -> 758,466
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 68)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 380)
  ; 323,380 -> 807,1050
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 83)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 380)
  ; 807,1050 -> 323,380
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 83)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 380)
  ; 323,380 -> 1146,379
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 83)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 380)
  ; 1146,379 -> 323,380
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 83)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 380)
  ; 323,380 -> 320,1195
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 82)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 380)
  ; 320,1195 -> 323,380
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 82)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 380)
  ; 323,380 -> 758,466
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 45)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 380)
  ; 758,466 -> 323,380
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 45)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 380)
  ; 118,724 -> 807,1050
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 77)
  (= (plow-cost city-1-loc-7 city-1-loc-1) 380)
  ; 807,1050 -> 118,724
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 77)
  (= (plow-cost city-1-loc-1 city-1-loc-7) 380)
  ; 118,724 -> 320,1195
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 52)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 380)
  ; 320,1195 -> 118,724
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 52)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 380)
  ; 118,724 -> 758,466
  (road_unknown city-1-loc-7 city-1-loc-5)
  (= (road-length city-1-loc-7 city-1-loc-5) 69)
  (= (plow-cost city-1-loc-7 city-1-loc-5) 380)
  ; 758,466 -> 118,724
  (road_unknown city-1-loc-5 city-1-loc-7)
  (= (road-length city-1-loc-5 city-1-loc-7) 69)
  (= (plow-cost city-1-loc-5 city-1-loc-7) 380)
  ; 118,724 -> 323,380
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 40)
  (= (plow-cost city-1-loc-7 city-1-loc-6) 380)
  ; 323,380 -> 118,724
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 40)
  (= (plow-cost city-1-loc-6 city-1-loc-7) 380)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-1)
  (at package-3 city-1-loc-7)
  (at package-4 city-1-loc-6)
  (at package-5 city-1-loc-7)
 )
 (:goal (and
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-5)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-5)
  (at package-5 city-1-loc-6)
 ))
 (:metric minimize (total-cost))
)
