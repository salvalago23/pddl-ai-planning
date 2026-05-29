; sed -i -e 's/\r$//' plan.bash

(define (domain ejercicio1)

(:requirements :strips :typing)

(:types
    robot waypoint
)

(:predicates
	(robot_en ?r - robot ?w - waypoint)

    (es_unido ?wp_actual - waypoint ?wp_destino - waypoint)
    ;(es_norte ?wp_actual - waypoint ?wp_destino - waypoint)
    ;(es_sur ?wp_actual - waypoint ?wp_destino - waypoint)
    ;(es_este ?wp_actual - waypoint ?wp_destino - waypoint)
    ;(es_oeste ?wp_actual - waypoint ?wp_destino - waypoint)

    ;(libre ?wp_actual - waypoint)
    ;(limpio ?wp_actual - waypoint)
)

;;(:functions
    ;; Incluye tus funciones aqui    
;;)

;; Mueve el robot entre dos waypoints
(:action move

	:parameters (?robot1 - robot ?wp_actual - waypoint ?wp_destino - waypoint)

    :precondition (and (robot_en ?robot1 ?wp_actual)(es_unido ?wp_actual ?wp_destino))

    :effect (and (robot_en ?robot1 ?wp_destino)(not (robot_en ?robot1 ?wp_actual)))

)

)
