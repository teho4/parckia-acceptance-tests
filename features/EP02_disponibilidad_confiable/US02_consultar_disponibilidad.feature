@EP02 @US02
Característica: US02 – Consultar la disponibilidad de un estacionamiento
  Como conductor,
  quiero ver si un estacionamiento tiene espacios libres,
  para evitar recorridos innecesarios.

  @PA-US02-01 @CA-02-1 @principal
  Escenario: Estacionamiento con espacio
    Dado un estacionamiento con capacidad de 100 espacios y 40 libres
    Cuando el conductor lo selecciona
    Entonces ve el estado "Con espacio"
    Y ve 40 espacios libres

  @PA-US02-02 @CA-02-2 @alternativo
  Escenario: Estacionamiento casi lleno
    Dado un estacionamiento con capacidad de 100 espacios y 8 libres
    Cuando el conductor lo selecciona
    Entonces ve el estado "Casi lleno"
    Y ve 8 espacios libres

  @PA-US02-03 @CA-02-1 @alternativo
  Escenario: Estacionamiento lleno
    Dado un estacionamiento con capacidad de 100 espacios y 0 libres
    Cuando el conductor lo selecciona
    Entonces ve el estado "Lleno"

  @PA-US02-04 @CA-02-3 @excepcion
  Escenario: Estacionamiento sin disponibilidad reportada
    Dado un estacionamiento que aún no reporta disponibilidad
    Cuando el conductor lo selecciona
    Entonces ve "Disponibilidad no registrada"
    Y no ve ningún estado de ocupación

  @PA-US02-05 @CA-02-2 @valor_limite
  Esquema del escenario: Umbral exacto de "Casi lleno"
    Dado un estacionamiento con capacidad de <capacidad> espacios y <libres> libres
    Cuando el conductor lo selecciona
    Entonces ve el estado "<estado_esperado>"

    Ejemplos:
      | capacidad | libres | estado_esperado |
      | 100       | 10     | Casi lleno      |
      | 100       | 11     | Con espacio     |
