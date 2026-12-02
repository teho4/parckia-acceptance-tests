@EP01 @US05
Característica: US05 – Consultar horario, tarifa y dirección
  Como conductor,
  quiero ver la dirección, el horario y la tarifa de un estacionamiento,
  para elegir el que mejor se ajuste a lo que necesito.

  @PA-US05-01 @CA-05-1 @principal
  Escenario: Detalle con todos los datos
    Dado un estacionamiento registrado con los siguientes datos:
      | campo     | valor                    |
      | direccion | Av. Larco 345, Miraflores |
      | horario   | 08:00--22:00             |
      | tarifa    | S/ 6.00 por hora         |
    Cuando el conductor abre su detalle
    Entonces ve la dirección "Av. Larco 345, Miraflores", el horario "08:00--22:00" y la tarifa referencial "S/ 6.00 por hora"

  @PA-US05-02 @CA-05-2 @excepcion
  Escenario: Tarifa no declarada
    Dado un estacionamiento sin tarifa registrada
    Cuando el conductor abre su detalle
    Entonces el campo tarifa muestra "No declarado"

  @PA-US05-03 @CA-05-2 @excepcion
  Escenario: Horario no declarado
    Dado un estacionamiento sin horario registrado
    Cuando el conductor abre su detalle
    Entonces el campo horario muestra "No declarado"
    Y no se muestra ningún horario por defecto
