(define (problem task3_1)
(:domain ejercicio3)

(:objects
    wp00 wp01 wp02 wp03
    wp10 wp11 wp12 wp13
    wp20 wp21 wp22 wp23
    wp30 wp31 wp32 wp33 - waypoint
    robot1 - robot
)

(:init
    (robot_en robot1 wp00)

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

    (es_punto_vaciado wp00)
    (es_punto_vaciado wp03)

    (papelera_vacia robot1)

    (esta_sucio wp31)
    (esta_sucio wp30)

    (= (bateria_actual robot1) 100)
 
    ;(= (bateria_consumida robot1) 0)

    (= (bateria_gasto_limpieza robot1) 5)
    (= (bateria_gasto_empty robot1) 3)

    ; Primera columna de arriba a abajo
    (= (bateria_gasto_movimiento wp00 wp10) 4)
    (= (bateria_gasto_movimiento wp10 wp20) 4)
    (= (bateria_gasto_movimiento wp20 wp30) 4)
    ; Primera columna de abajo a arriba
    (= (bateria_gasto_movimiento wp30 wp20) 4)
    (= (bateria_gasto_movimiento wp20 wp10) 4)
    (= (bateria_gasto_movimiento wp10 wp00) 4)
    ; Segunda columna de arriba a abajo
    (= (bateria_gasto_movimiento wp01 wp11) 4)
    (= (bateria_gasto_movimiento wp11 wp21) 4)
    (= (bateria_gasto_movimiento wp21 wp31) 4)
    ; Segunda columna de abajo a arriba
    (= (bateria_gasto_movimiento wp31 wp21) 4)
    (= (bateria_gasto_movimiento wp21 wp11) 4)
    (= (bateria_gasto_movimiento wp11 wp01) 4)
    ; Tercera columna de arriba a abajo
    (= (bateria_gasto_movimiento wp02 wp12) 1)
    (= (bateria_gasto_movimiento wp12 wp22) 1)
    (= (bateria_gasto_movimiento wp22 wp32) 1)
    ; Tercera columna de abajo a arriba
    (= (bateria_gasto_movimiento wp32 wp22) 4)
    (= (bateria_gasto_movimiento wp22 wp12) 4)
    (= (bateria_gasto_movimiento wp12 wp02) 4)
    ; Cuarta columna de arriba a abajo
    (= (bateria_gasto_movimiento wp03 wp13) 4)
    (= (bateria_gasto_movimiento wp13 wp23) 4)
    (= (bateria_gasto_movimiento wp23 wp33) 4)
    ; Cuarta columna de abajo a arriba
    (= (bateria_gasto_movimiento wp33 wp23) 1)
    (= (bateria_gasto_movimiento wp23 wp13) 1)
    (= (bateria_gasto_movimiento wp13 wp03) 1)

    ; Primera fila de derecha a izquierda
    (= (bateria_gasto_movimiento wp00 wp01) 4)
    (= (bateria_gasto_movimiento wp01 wp02) 6)
    (= (bateria_gasto_movimiento wp02 wp03) 4)
    ; Primera fila de izquierda a derecha
    (= (bateria_gasto_movimiento wp03 wp02) 1)
    (= (bateria_gasto_movimiento wp02 wp01) 4)
    (= (bateria_gasto_movimiento wp01 wp00) 4)
    ; Segunda fila de derecha a izquierda
    (= (bateria_gasto_movimiento wp10 wp11) 4)
    (= (bateria_gasto_movimiento wp11 wp12) 4)
    (= (bateria_gasto_movimiento wp12 wp13) 4)
    ; Segunda fila de izquierda a derecha
    (= (bateria_gasto_movimiento wp13 wp12) 4)
    (= (bateria_gasto_movimiento wp12 wp11) 4)
    (= (bateria_gasto_movimiento wp11 wp10) 4)
    ; Tercera fila de derecha a izquierda
    (= (bateria_gasto_movimiento wp20 wp21) 4)
    (= (bateria_gasto_movimiento wp21 wp22) 4)
    (= (bateria_gasto_movimiento wp22 wp23) 4)
    ; Tercera fila de izquierda a derecha
    (= (bateria_gasto_movimiento wp23 wp22) 4)
    (= (bateria_gasto_movimiento wp22 wp21) 4)
    (= (bateria_gasto_movimiento wp21 wp20) 4)

    ; Cuarta fila de derecha a izquierda
    (= (bateria_gasto_movimiento wp30 wp31) 1)
    (= (bateria_gasto_movimiento wp31 wp32) 1)
    (= (bateria_gasto_movimiento wp32 wp33) 1)
    ; Cuarta fila de izquierda a derecha
    (= (bateria_gasto_movimiento wp33 wp32) 4)
    (= (bateria_gasto_movimiento wp32 wp31) 1)
    (= (bateria_gasto_movimiento wp31 wp30) 4)

)

(:goal (and
    (not (esta_sucio wp31))(not (esta_sucio wp30))(papelera_vacia robot1))
)

(:metric maximize (bateria_actual robot1))

)
