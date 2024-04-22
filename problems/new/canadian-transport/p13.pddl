; Canadian Transport sequential-1cities-7nodes-340size-7degree-340mindistance-1trucks-4packages-15535seed

(define (problem canadian-transport-sequential-1cities-7nodes-340size-7degree-340mindistance-1trucks-4packages-15535seed)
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
  ; 966,546 -> 630,1143
  (road_unknown city-1-loc-2 city-1-loc-1)
  (= (road-length city-1-loc-2 city-1-loc-1) 69)
  (= (plow-cost city-1-loc-2 city-1-loc-1) 340)
  ; 630,1143 -> 966,546
  (road_unknown city-1-loc-1 city-1-loc-2)
  (= (road-length city-1-loc-1 city-1-loc-2) 69)
  (= (plow-cost city-1-loc-1 city-1-loc-2) 340)
  ; 72,794 -> 630,1143
  (road_unknown city-1-loc-3 city-1-loc-1)
  (= (road-length city-1-loc-3 city-1-loc-1) 66)
  (= (plow-cost city-1-loc-3 city-1-loc-1) 340)
  ; 630,1143 -> 72,794
  (road_unknown city-1-loc-1 city-1-loc-3)
  (= (road-length city-1-loc-1 city-1-loc-3) 66)
  (= (plow-cost city-1-loc-1 city-1-loc-3) 340)
  ; 293,334 -> 966,546
  (road_unknown city-1-loc-4 city-1-loc-2)
  (= (road-length city-1-loc-4 city-1-loc-2) 71)
  (= (plow-cost city-1-loc-4 city-1-loc-2) 340)
  ; 966,546 -> 293,334
  (road_unknown city-1-loc-2 city-1-loc-4)
  (= (road-length city-1-loc-2 city-1-loc-4) 71)
  (= (plow-cost city-1-loc-2 city-1-loc-4) 340)
  ; 293,334 -> 72,794
  (road_unknown city-1-loc-4 city-1-loc-3)
  (= (road-length city-1-loc-4 city-1-loc-3) 51)
  (= (plow-cost city-1-loc-4 city-1-loc-3) 340)
  ; 72,794 -> 293,334
  (road_unknown city-1-loc-3 city-1-loc-4)
  (= (road-length city-1-loc-3 city-1-loc-4) 51)
  (= (plow-cost city-1-loc-3 city-1-loc-4) 340)
  ; 149,11 -> 293,334
  (road_unknown city-1-loc-5 city-1-loc-4)
  (= (road-length city-1-loc-5 city-1-loc-4) 36)
  (= (plow-cost city-1-loc-5 city-1-loc-4) 340)
  ; 293,334 -> 149,11
  (road_unknown city-1-loc-4 city-1-loc-5)
  (= (road-length city-1-loc-4 city-1-loc-5) 36)
  (= (plow-cost city-1-loc-4 city-1-loc-5) 340)
  ; 793,35 -> 966,546
  (road_unknown city-1-loc-6 city-1-loc-2)
  (= (road-length city-1-loc-6 city-1-loc-2) 54)
  (= (plow-cost city-1-loc-6 city-1-loc-2) 340)
  ; 966,546 -> 793,35
  (road_unknown city-1-loc-2 city-1-loc-6)
  (= (road-length city-1-loc-2 city-1-loc-6) 54)
  (= (plow-cost city-1-loc-2 city-1-loc-6) 340)
  ; 793,35 -> 293,334
  (road_unknown city-1-loc-6 city-1-loc-4)
  (= (road-length city-1-loc-6 city-1-loc-4) 59)
  (= (plow-cost city-1-loc-6 city-1-loc-4) 340)
  ; 293,334 -> 793,35
  (road_unknown city-1-loc-4 city-1-loc-6)
  (= (road-length city-1-loc-4 city-1-loc-6) 59)
  (= (plow-cost city-1-loc-4 city-1-loc-6) 340)
  ; 793,35 -> 149,11
  (road_unknown city-1-loc-6 city-1-loc-5)
  (= (road-length city-1-loc-6 city-1-loc-5) 65)
  (= (plow-cost city-1-loc-6 city-1-loc-5) 340)
  ; 149,11 -> 793,35
  (road_unknown city-1-loc-5 city-1-loc-6)
  (= (road-length city-1-loc-5 city-1-loc-6) 65)
  (= (plow-cost city-1-loc-5 city-1-loc-6) 340)
  ; 587,760 -> 630,1143
  (road_unknown city-1-loc-7 city-1-loc-1)
  (= (road-length city-1-loc-7 city-1-loc-1) 39)
  (= (plow-cost city-1-loc-7 city-1-loc-1) 340)
  ; 630,1143 -> 587,760
  (road_unknown city-1-loc-1 city-1-loc-7)
  (= (road-length city-1-loc-1 city-1-loc-7) 39)
  (= (plow-cost city-1-loc-1 city-1-loc-7) 340)
  ; 587,760 -> 966,546
  (road_unknown city-1-loc-7 city-1-loc-2)
  (= (road-length city-1-loc-7 city-1-loc-2) 44)
  (= (plow-cost city-1-loc-7 city-1-loc-2) 340)
  ; 966,546 -> 587,760
  (road_unknown city-1-loc-2 city-1-loc-7)
  (= (road-length city-1-loc-2 city-1-loc-7) 44)
  (= (plow-cost city-1-loc-2 city-1-loc-7) 340)
  ; 587,760 -> 72,794
  (road_unknown city-1-loc-7 city-1-loc-3)
  (= (road-length city-1-loc-7 city-1-loc-3) 52)
  (= (plow-cost city-1-loc-7 city-1-loc-3) 340)
  ; 72,794 -> 587,760
  (road_unknown city-1-loc-3 city-1-loc-7)
  (= (road-length city-1-loc-3 city-1-loc-7) 52)
  (= (plow-cost city-1-loc-3 city-1-loc-7) 340)
  ; 587,760 -> 293,334
  (road_unknown city-1-loc-7 city-1-loc-4)
  (= (road-length city-1-loc-7 city-1-loc-4) 52)
  (= (plow-cost city-1-loc-7 city-1-loc-4) 340)
  ; 293,334 -> 587,760
  (road_unknown city-1-loc-4 city-1-loc-7)
  (= (road-length city-1-loc-4 city-1-loc-7) 52)
  (= (plow-cost city-1-loc-4 city-1-loc-7) 340)
  ; 587,760 -> 793,35
  (road_unknown city-1-loc-7 city-1-loc-6)
  (= (road-length city-1-loc-7 city-1-loc-6) 76)
  (= (plow-cost city-1-loc-7 city-1-loc-6) 340)
  ; 793,35 -> 587,760
  (road_unknown city-1-loc-6 city-1-loc-7)
  (= (road-length city-1-loc-6 city-1-loc-7) 76)
  (= (plow-cost city-1-loc-6 city-1-loc-7) 340)
  (at truck-1 city-1-loc-3)
  (capacity truck-1 capacity-2)
  (at package-1 city-1-loc-1)
  (at package-2 city-1-loc-4)
  (at package-3 city-1-loc-2)
  (at package-4 city-1-loc-5)
 )
 (:goal (and
  (at package-1 city-1-loc-7)
  (at package-2 city-1-loc-7)
  (at package-3 city-1-loc-3)
  (at package-4 city-1-loc-7)
 ))
 (:metric minimize (total-cost))
)
