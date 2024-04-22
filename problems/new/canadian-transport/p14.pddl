; Canadian Transport sequential-1cities-7nodes-340size-7degree-340mindistance-1trucks-5packages-50961seed

(define (problem canadian-transport-sequential-1cities-7nodes-340size-7degree-340mindistance-1trucks-5packages-50961seed)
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
  ; 1006,757 -> 1123,137
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 64)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 340)
  ; 1123,137 -> 1006,757
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 64)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 340)
  ; 595,986 -> 1006,757
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 47)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 340)
  ; 1006,757 -> 595,986
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 47)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 340)
  ; 595,986 -> 142,622
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 59)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 340)
  ; 142,622 -> 595,986
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 59)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 340)
  ; 889,428 -> 1123,137
  (road_unknown city-1-loc-5 city-1-loc-1)
  (= (road-length city-1-loc-5 city-1-loc-1) 38)
  (= (plow-cost city-1-loc-5 city-1-loc-1) 340)
  ; 1123,137 -> 889,428
  (road_unknown city-1-loc-1 city-1-loc-5)
  (= (road-length city-1-loc-1 city-1-loc-5) 38)
  (= (plow-cost city-1-loc-1 city-1-loc-5) 340)
  ; 889,428 -> 1006,757
  (road_unknown city-1-loc-5 city-1-loc-2)
  (= (road-length city-1-loc-5 city-1-loc-2) 35)
  (= (plow-cost city-1-loc-5 city-1-loc-2) 340)
  ; 1006,757 -> 889,428
  (road_unknown city-1-loc-2 city-1-loc-5)
  (= (road-length city-1-loc-2 city-1-loc-5) 35)
  (= (plow-cost city-1-loc-2 city-1-loc-5) 340)
  ; 889,428 -> 142,622
  (road_unknown city-1-loc-5 city-1-loc-3)
  (= (road-length city-1-loc-5 city-1-loc-3) 78)
  (= (plow-cost city-1-loc-5 city-1-loc-3) 340)
  ; 142,622 -> 889,428
  (road_unknown city-1-loc-3 city-1-loc-5)
  (= (road-length city-1-loc-3 city-1-loc-5) 78)
  (= (plow-cost city-1-loc-3 city-1-loc-5) 340)
  ; 889,428 -> 595,986
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 64)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 340)
  ; 595,986 -> 889,428
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 64)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 340)
  ; 382,289 -> 1123,137
  (road_unknown city-1-loc-6 city-1-loc-1)
  (= (road-length city-1-loc-6 city-1-loc-1) 76)
  (= (plow-cost city-1-loc-6 city-1-loc-1) 340)
  ; 1123,137 -> 382,289
  (road_unknown city-1-loc-1 city-1-loc-6)
  (= (road-length city-1-loc-1 city-1-loc-6) 76)
  (= (plow-cost city-1-loc-1 city-1-loc-6) 340)
  ; 382,289 -> 142,622
  (road_unknown city-1-loc-6 city-1-loc-3)
  (= (road-length city-1-loc-6 city-1-loc-3) 41)
  (= (plow-cost city-1-loc-6 city-1-loc-3) 340)
  ; 142,622 -> 382,289
  (road_unknown city-1-loc-3 city-1-loc-6)
  (= (road-length city-1-loc-3 city-1-loc-6) 41)
  (= (plow-cost city-1-loc-3 city-1-loc-6) 340)
  ; 382,289 -> 595,986
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 73)
  (= (plow-cost city-1-loc-6 city-1-loc-4) 340)
  ; 595,986 -> 382,289
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 73)
  (= (plow-cost city-1-loc-4 city-1-loc-6) 340)
  ; 382,289 -> 889,428
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 53)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 340)
  ; 889,428 -> 382,289
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 53)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 340)
  ; 167,1111 -> 142,622
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 49)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 340)
  ; 142,622 -> 167,1111
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 49)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 340)
  ; 167,1111 -> 595,986
  (road_unknown city-1-loc-7 city-1-loc-4)
  (= (road-length city-1-loc-7 city-1-loc-4) 45)
  (= (plow-cost city-1-loc-7 city-1-loc-4) 340)
  ; 595,986 -> 167,1111
  (road_unknown city-1-loc-4 city-1-loc-7)
  (= (road-length city-1-loc-4 city-1-loc-7) 45)
  (= (plow-cost city-1-loc-4 city-1-loc-7) 340)
  (at truck-1 city-1-loc-4)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-3)
  (at package-2 city-1-loc-7)
  (at package-3 city-1-loc-5)
  (at package-4 city-1-loc-4)
  (at package-5 city-1-loc-5)
 )
 (:goal (and
  (at package-1 city-1-loc-5)
  (at package-2 city-1-loc-2)
  (at package-3 city-1-loc-1)
  (at package-4 city-1-loc-5)
  (at package-5 city-1-loc-7)
 ))
 (:metric minimize (total-cost))
)
