(define (problem space_mission)
  (:domain space_domain)

  ;; Objects
  (:objects
    isro nasa esa - rocket
    w11 w12 w13 w14 w21 w22 w23 w24 w31 w32 w33 w34 wm1 wm2 wm3 wm4 wr1 wr2 wr3 wr4 - warehouse
    t1 t2 t3 tm tr - truck
    e1 e2 e3 m1 r1 - launchpad
    food fuel water accessories - item
  )

  ;; Initial state
  (:init
    ;; Locations of rockets
    (at isro e1)
    (at nasa e2)
    (at esa e3)

    ;; Availability of rockets
    (rocket-available isro)
    (rocket-available nasa)
    (rocket-available esa)

    ;; Locations of trucks
    (truck-at-launchpad t1 e1)
    (truck-at-launchpad t2 e2)
    (truck-at-launchpad t3 e3)
    (truck-at-launchpad tm m1)
    (truck-at-launchpad tr r1)

    ;; Availability of trucks
    (truck-available t1)
    (truck-available t2)
    (truck-available t3)
    (truck-available tm)
    (truck-available tr)

    ;; Warehouses at each launchpad
    (warehouse-in w11 e1)
    (warehouse-in w12 e1)
    (warehouse-in w13 e1)
    (warehouse-in w14 e1)
    (warehouse-in w21 e2)
    (warehouse-in w22 e2)
    (warehouse-in w23 e2)
    (warehouse-in w24 e2)
    (warehouse-in w31 e3)
    (warehouse-in w32 e3)
    (warehouse-in w33 e3)
    (warehouse-in w34 e3)
    (warehouse-in wm1 m1)
    (warehouse-in wm2 m1)
    (warehouse-in wm3 m1)
    (warehouse-in wm4 m1)
    (warehouse-in wr1 r1)
    (warehouse-in wr2 r1)
    (warehouse-in wr3 r1)
    (warehouse-in wr4 r1)

    ;; Items in warehouses
    (at-warehouse food w31)
    (at-warehouse fuel w32)
    (at-warehouse water w33)
    (at-warehouse accessories w34)
     (at-warehouse food w11)
    (at-warehouse fuel w12)
    (at-warehouse water w13)
    (at-warehouse accessories w14)

    ;; Connected launchpads for rockets
    (connected e1 m1)
    (connected e1 r1)
    (connected m1 e1)
    (connected r1 e1)
    (connected e2 m1)
    (connected e2 r1)
    (connected m1 e2)
    (connected r1 e2)
    (connected e3 m1)
    (connected e3 r1)
    (connected m1 e3)
    (connected r1 e3)
    
    ;; Initial total cost
    (= (total-cost) 0)
  )

  ;; Goal state
  (:goal
    (and
      (at-warehouse food wm1)
      (at-warehouse fuel wm2)
      (at-warehouse water wm3)
      (at-warehouse accessories wm4)
      (at-warehouse food wr1)
      (at-warehouse fuel wr2)
      (at-warehouse water wr3)
      (at-warehouse accessories wr4)
    )
  )
  (:metric minimize (total-cost))
)
