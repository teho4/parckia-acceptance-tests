@EP02 @US03
Característica: US03 – Mostrar la hora de actualización
  Como conductor,
  quiero ver cuándo se actualizó la disponibilidad,
  para decidir si confío en el dato sin verificar en persona.

  @PA-US03-01 @CA-03-1 @principal
  Escenario: Mostrar hora y antigüedad
    Dado que la disponibilidad de un estacionamiento se actualizó a las "14:05"
    Cuando el conductor la consulta a las "14:10"
    Entonces el indicador muestra la hora "14:05"
    Y el indicador muestra una antigüedad de 5 minutos

  @PA-US03-02 @CA-03-2 @valor_limite
  Escenario: Dato en el límite de vigencia
    Dado que el dato de disponibilidad tiene exactamente 15 minutos de antigüedad
    Cuando el conductor consulta el estacionamiento
    Entonces el indicador no se marca como "Desactualizado"

  @PA-US03-03 @CA-03-2 @valor_limite
  Escenario: Dato que supera la vigencia
    Dado que el dato de disponibilidad tiene 16 minutos de antigüedad
    Cuando el conductor consulta el estacionamiento
    Entonces el indicador se marca como "Desactualizado"
