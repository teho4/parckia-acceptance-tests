@EP02 @US08
Característica: US08 – Indicar cuando la disponibilidad no es confiable
  Como conductor,
  quiero saber cuándo un dato no es confiable,
  para no decidir con información desactualizada.

  @PA-US08-01 @CA-08-1 @principal
  Escenario: Dato fuera de vigencia
    Dado un estacionamiento cuyo dato tiene 20 minutos de antigüedad
    Cuando el conductor lo consulta
    Entonces ve "Sin información reciente"
    Y no ve el estado de disponibilidad
    Y la hora de actualización aparece marcada como "Desactualizado"

  @PA-US08-02 @CA-08-2 @alternativo
  Escenario: Detección marcada como no confiable
    Dado un estacionamiento con la detección marcada como no confiable
    Cuando el conductor lo consulta
    Entonces ve "Sin información reciente"

  @PA-US08-03 @CA-08-3 @alternativo
  Escenario: Recuperación del dato
    Dado un estacionamiento que mostraba "Sin información reciente"
    Cuando la cámara vuelve a reportar y se actualiza el dato
    Entonces el conductor ve nuevamente el estado de disponibilidad sin intervención manual
