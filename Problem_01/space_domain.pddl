(define (domain space_domain)
  (:requirements :strips :typing :action-costs)

  ;; Types
  (:types
    rocket warehouse truck launchpad item - object
    isro nasa esa - rocket
    w11 w12 w13 w14 w21 w22 w23 w24 w31 w32 w33 w34 wm1 wm2 wm3 wm4 wr1 wr2 wr3 wr4 - warehouse
    t1 t2 t3 tm tr - truck
    e1 e2 e3 m1 r1 - launchpad
    food fuel water accessories - item
  )

  ;; Predicates
  (:predicates
    (at ?obj - object ?loc - launchpad)
    (at-warehouse ?item - item ?warehouse - warehouse)
    (in-truck ?item - item ?truck - truck)
    (in-rocket ?item - item ?rocket - rocket)
    (rocket-available ?rocket - rocket)
    (truck-available ?truck - truck)
    (warehouse-in ?warehouse - warehouse ?launchpad - launchpad)
    (connected ?from ?to - launchpad)
    (truck-at-warehouse ?truck - truck ?warehouse - warehouse)
    (truck-at-launchpad ?truck - truck ?launchpad - launchpad)
  )
  
  ;; Functions
  (:functions
    (total-cost)
  )

  ;; Actions

  ;; Loading an item into a truck
  (:action load-truck
    :parameters (?truck - truck ?item - item ?warehouse - warehouse ?loc - launchpad)
    :precondition (and
      (truck-available ?truck)
      (at-warehouse ?item ?warehouse)
      
      (warehouse-in ?warehouse ?loc)
      (truck-at-warehouse ?truck ?warehouse)
    )
    :effect (and
      (not (at-warehouse ?item ?warehouse))
      (in-truck ?item ?truck)
      (increase (total-cost) 1)
    )
  )

  ;; Unloading an item from a truck to a warehouse
  (:action unload-truck
    :parameters (?truck - truck ?item - item ?warehouse - warehouse ?loc - launchpad)
    :precondition (and
      (in-truck ?item ?truck)
      (warehouse-in ?warehouse ?loc)
      (truck-at-warehouse ?truck ?warehouse)
    )
    :effect (and
      (not (in-truck ?item ?truck))
      (at-warehouse ?item ?warehouse)
      (increase (total-cost) 1)
    )
  )

  ;; Moving a truck within a launchpad
  (:action move-truck-warehouse
    :parameters (?truck - truck ?from ?to - warehouse ?loc - launchpad)
    :precondition (and
      (truck-available ?truck)
      (warehouse-in ?from ?loc)
      (warehouse-in ?to ?loc)
      (truck-at-warehouse ?truck ?from)
    )
    :effect (and
      (not (truck-at-warehouse ?truck ?from))
      (truck-at-warehouse ?truck ?to)
      (increase (total-cost) 1)
    )
  )

  ;; Moving a truck from a launchpad to a warehouse
  (:action move-truck-launchpad-to-warehouse
    :parameters (?truck - truck ?from - launchpad ?to - warehouse)
    :precondition (and
      (truck-available ?truck)
      (truck-at-launchpad ?truck ?from)
      (warehouse-in ?to ?from)
    )
    :effect (and
      (not (truck-at-launchpad ?truck ?from))
      (truck-at-warehouse ?truck ?to)
      (increase (total-cost) 1)
    )
  )

  ;; Moving a truck from a warehouse to a launchpad
  (:action move-truck-warehouse-to-launchpad
    :parameters (?truck - truck ?from - warehouse ?to - launchpad)
    :precondition (and
      (truck-available ?truck)
      (truck-at-warehouse ?truck ?from)
      (warehouse-in ?from ?to)
    )
    :effect (and
      (not (truck-at-warehouse ?truck ?from))
      (truck-at-launchpad ?truck ?to)
      (increase (total-cost) 1)
    )
  )

  ;; Loading an item into a rocket
  (:action load-rocket
    :parameters (?rocket - rocket ?item - item ?truck - truck ?loc - launchpad)
    :precondition (and
      (rocket-available ?rocket)
      (in-truck ?item ?truck)
      (truck-at-launchpad ?truck ?loc)
      (at ?rocket ?loc)
    )
    :effect (and
      (not (in-truck ?item ?truck))
      (in-rocket ?item ?rocket)
      (increase (total-cost) 1)
    )
  )

  ;; Unloading an item from a rocket to a truck
  (:action unload-rocket
    :parameters (?rocket - rocket ?truck - truck ?item - item  ?loc - launchpad)
    :precondition (and
      (truck-at-launchpad ?truck ?loc)
      
      (in-rocket ?item ?rocket)
      (at ?rocket ?loc)
      
    )
    :effect (and
      (not (in-rocket ?item ?rocket))
      (in-truck ?item ?truck)
      (increase (total-cost) 1)
    )
  )

  ;; Moving a rocket from one launchpad to another
  (:action move-rocket
    :parameters (?rocket - rocket ?from ?to - launchpad)
    :precondition (and
      (rocket-available ?rocket)
      (at ?rocket ?from)
      (connected ?from ?to)
    )
    :effect (and
      (not (at ?rocket ?from))
      (at ?rocket ?to)
      (increase (total-cost) 1)
    )
  )
)
