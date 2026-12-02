@EP04 @US11
Característica: US11 – Consultar la ocupación por día y franja horaria
  Como encargado,
  quiero revisar la ocupación por día y franja horaria,
  para identificar los horarios de mayor demanda.

  @PA-US11-01 @CA-11-1 @principal
  Escenario: Consulta con 14 días de registros
    Dado que existen 14 días de registros de ocupación con las siguientes franjas:
      | franja_horaria |
      | 06:00--12:00   |
      | 12:00--18:00   |
      | 18:00--22:00   |
    Cuando el encargado elige ese rango de fechas
    Entonces ve la ocupación promedio por franja horaria y por día de la semana

  @PA-US11-02 @CA-11-1 @valor_limite
  Escenario: Consulta en el mínimo de 7 días
    Dado que existen exactamente 7 días de registros de ocupación
    Cuando el encargado consulta la ocupación
    Entonces ve la ocupación promedio por franja horaria y por día de la semana

  @PA-US11-03 @CA-11-2 @excepcion
  Escenario: Consulta con 5 días de registros
    Dado que existen solo 5 días de registros de ocupación
    Cuando el encargado consulta la ocupación
    Entonces ve el mensaje "Todavía no hay datos suficientes"
