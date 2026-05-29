(define (domain ejercicio5)
  (:requirements :strips :typing :durative-actions)
  (:types robot waypoint)
  (:predicates 	       
        (robot_en ?r - robot ?w - waypoint)

        (es_libre ?wp_actual -waypoint)
        (es_unido ?wp_actual - waypoint ?wp_destino - waypoint)

        (papelera_vacia ?robot - robot)
        (papelera_llena ?robot -robot)
        (es_punto_vaciado ?wp_actual - waypoint)

        (esta_sucio ?wp_actual - waypoint)
        (esta_limpio ?wp_actual - waypoint)	       
)

  (:durative-action move
	     :parameters (?robot1 - robot ?wp_actual - waypoint ?wp_destino - waypoint)
		 :duration ( = ?duration 2)
	     :condition (and (at start (es_libre ?wp_destino)) (at start (robot_en ?robot1 ?wp_actual)) (at start(es_unido ?wp_actual ?wp_destino)))
	     :effect
	     (and (at start (not (es_libre ?wp_destino)))
		   (at start (robot_en ?robot1 ?wp_destino))
		   (at start (not (robot_en ?robot1 ?wp_actual)))
		   (at end (es_libre ?wp_actual))))

  (:durative-action clean
	     :parameters (?robot1 - robot ?wp_actual - waypoint)
		 :duration ( = ?duration 4)
	     :condition (and (at start (robot_en ?robot1 ?wp_actual))(at start (esta_sucio ?wp_actual))(at start (papelera_vacia ?robot1)))
	     :effect
	     (and (at end (esta_limpio ?wp_actual))
		   (at end (not (esta_sucio ?wp_actual)))
		   (at end (not (papelera_vacia ?robot1)))
		   (at end (papelera_llena ?robot1))))

  (:durative-action empty
	     :parameters (?robot1 - robot ?wp_actual - waypoint)
		 :duration ( = ?duration 4)
	     :condition (and (at start (robot_en ?robot1 ?wp_actual))(at start (es_punto_vaciado ?wp_actual))(at start (papelera_llena ?robot1)))
	     :effect
	     (and (at end (papelera_vacia ?robot1))
		   (at end (not (papelera_llena ?robot1)))
        )
	    
	)

)