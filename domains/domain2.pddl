(define (domain ejercicio2)

(:requirements :strips :typing :negative-preconditions)

(:types
    robot waypoint
)

(:predicates
	(robot_en ?r - robot ?w - waypoint)

    (es_unido ?wp_actual - waypoint ?wp_destino - waypoint)

    (papelera_vacia ?robot - robot)
    (es_punto_vaciado ?wp_actual - waypoint)

    (esta_sucio ?wp_actual - waypoint)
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

;; El robot limpia un waypoint
(:action clean

    :parameters (?robot1 - robot ?wp_actual - waypoint)

    :precondition (and (robot_en ?robot1 ?wp_actual)(esta_sucio ?wp_actual)(papelera_vacia ?robot1))

    :effect (and (not (esta_sucio ?wp_actual))(not (papelera_vacia ?robot1)))

)

;; El robot vacia su papelera
(:action empty

    :parameters (?robot1 - robot ?wp_actual - waypoint)

    :precondition (and (robot_en ?robot1 ?wp_actual)(es_punto_vaciado ?wp_actual)(not (papelera_vacia ?robot1)))

    :effect (papelera_vacia ?robot1)
    
)
)