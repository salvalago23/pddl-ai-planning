(define (problem task5_1)
(:domain ejercicio5)
(:objects
    wp00 wp01 wp02 wp03
    wp10 wp11 wp12 wp13
    wp20 wp21 wp22 wp23
    wp30 wp31 wp32 wp33 - waypoint
    robot1 robot2 - robot
)
(:init
    (robot_en robot1 wp00)
    (robot_en robot2 wp02)

    (es_unido wp00 wp01)
    (es_unido wp10 wp11)
    (es_unido wp20 wp21)
    (es_unido wp30 wp31)
    (es_unido wp01 wp02)
    (es_unido wp11 wp12)
    (es_unido wp21 wp22)
    (es_unido wp31 wp32)
    (es_unido wp02 wp03)
    (es_unido wp12 wp13)
    (es_unido wp22 wp23)
    (es_unido wp32 wp33)

    
    (es_unido wp00 wp10)
    (es_unido wp10 wp20)
    (es_unido wp20 wp30)
    (es_unido wp01 wp11)
    (es_unido wp11 wp21)
    (es_unido wp21 wp31)
    (es_unido wp02 wp12)
    (es_unido wp12 wp22)
    (es_unido wp22 wp32)
    (es_unido wp03 wp13)
    (es_unido wp13 wp23)
    (es_unido wp23 wp33)

    (es_unido wp10 wp00)
    (es_unido wp20 wp10)
    (es_unido wp30 wp20)
    (es_unido wp11 wp01)
    (es_unido wp21 wp11)
    (es_unido wp31 wp21)
    (es_unido wp12 wp02)
    (es_unido wp22 wp12)
    (es_unido wp32 wp22)
    (es_unido wp13 wp03)
    (es_unido wp23 wp13)
    (es_unido wp33 wp23)

    (es_unido wp01 wp00)
    (es_unido wp11 wp10)
    (es_unido wp21 wp20)
    (es_unido wp31 wp30)
    (es_unido wp02 wp01)
    (es_unido wp12 wp11)
    (es_unido wp22 wp21)
    (es_unido wp32 wp31)
    (es_unido wp03 wp02)
    (es_unido wp13 wp12)
    (es_unido wp23 wp22)
    (es_unido wp33 wp32)

    (es_libre wp01)
    (es_libre wp03)
    (es_libre wp10)
    (es_libre wp11)
    (es_libre wp12)
    (es_libre wp13)
    (es_libre wp20)
    (es_libre wp21)
    (es_libre wp22)
    (es_libre wp23)
    (es_libre wp30)
    (es_libre wp31)
    (es_libre wp32)
    (es_libre wp33)

    (es_punto_vaciado wp00)
;    (es_punto_vaciado wp30)


    (papelera_vacia robot1)
    (papelera_vacia robot2)


    (esta_sucio wp33)
    (esta_sucio wp30)

    (esta_limpio wp00)
    (esta_limpio wp01)
    (esta_limpio wp02)    
    (esta_limpio wp03)
    (esta_limpio wp10)
    (esta_limpio wp11)
    (esta_limpio wp12)
    (esta_limpio wp13)
    (esta_limpio wp20)
    (esta_limpio wp21)
    (esta_limpio wp22)
    (esta_limpio wp23)
    (esta_limpio wp31)
    (esta_limpio wp32)
)

(:goal (and (esta_limpio wp30)(esta_limpio wp33)(papelera_vacia robot1)(papelera_vacia robot2)))
)


