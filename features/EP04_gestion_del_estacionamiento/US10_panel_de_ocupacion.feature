@EP04 @US10
Característica: US10 – Ver la ocupación actual en un panel
  Como encargado,
  quiero ver cuántos espacios están libres y ocupados en este momento,
  para atender a los conductores sin consultar espacio por espacio.

  @PA-US10-01 @CA-10-1 @principal
  Escenario: Ver el panel
    Dado un estacionamiento de 100 espacios con 60 ocupados
    Cuando el encargado abre el panel
    Entonces ve capacidad 100, 40 libres y 60 ocupados
    Y ve la hora de la última actualización

  @PA-US10-02 @CA-10-2 @alternativo
  Escenario: Ajuste manual válido
    Dado un estacionamiento de 100 espacios sin cámaras
    Cuando el encargado ajusta los ocupados a 75
    Entonces el panel muestra 25 libres
    Y registra la hora del ajuste

  @PA-US10-03 @CA-10-3 @excepcion
  Escenario: Ajuste mayor a la capacidad
    Dado un estacionamiento de 100 espacios
    Cuando el encargado intenta ajustar los ocupados a 105
    Entonces el sistema rechaza el ajuste
    Y muestra el mensaje "El máximo permitido es 100"

  @PA-US10-04 @CA-10-2 @CA-10-3 @valor_limite
  Escenario: Ajuste igual a la capacidad
    Dado un estacionamiento de 100 espacios
    Cuando el encargado ajusta los ocupados a 100
    Entonces el panel muestra 0 libres
    Y registra la hora del ajuste
