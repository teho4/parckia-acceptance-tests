@EP04 @US09
Característica: US09 – Registrar un estacionamiento y sus espacios
  Como encargado,
  quiero registrar mi estacionamiento con su ubicación, capacidad y horario,
  para que los conductores puedan encontrarlo.

  @PA-US09-01 @CA-09-1 @principal
  Escenario: Registrar con los campos obligatorios
    Dado un encargado con sesión iniciada
    Cuando registra un estacionamiento con los siguientes datos:
      | campo            | valor                    |
      | nombre           | Cochera San Martín       |
      | ubicacion        | Av. Larco 345, Miraflores |
      | capacidad        | 50                       |
      | espacios_libres  | 50                       |
      | horario          | Lun a dom, 06:00 a 22:00 |
      | tarifa           |                          |
    Entonces el estacionamiento queda registrado
    Y el estacionamiento es visible para los conductores

  @PA-US09-02 @CA-09-2 @excepcion
  Escenario: Capacidad igual a cero
    Dado un encargado con sesión iniciada
    Cuando intenta registrar un estacionamiento con capacidad 0
    Entonces el sistema indica el campo "Capacidad"
    Y no registra el estacionamiento

  @PA-US09-03 @CA-09-2 @excepcion
  Escenario: Falta un dato obligatorio
    Dado un encargado con sesión iniciada
    Cuando intenta guardar el registro sin indicar el horario
    Entonces el sistema indica el campo "Horario"
    Y no registra el estacionamiento

  @PA-US09-04 @CA-09-3 @excepcion
  Escenario: Ubicación duplicada
    Dado que ya existe un estacionamiento registrado en la misma ubicación
    Cuando el encargado intenta guardar un nuevo registro en ese punto
    Entonces el sistema muestra una advertencia antes de guardar

  @PA-US09-05 @CA-09-2 @excepcion
  Escenario: Capacidad negativa
    Dado un encargado con sesión iniciada
    Cuando intenta registrar un estacionamiento con capacidad -5
    Entonces el sistema indica el campo "Capacidad"
    Y no registra el estacionamiento

  @PA-US09-06 @CA-09-4 @excepcion
  Escenario: Espacios libres iniciales mayores que la capacidad
    Dado un encargado con sesión iniciada
    Cuando intenta registrar un estacionamiento con capacidad 50 y 60 espacios libres iniciales
    Entonces el sistema indica el campo "Espacios libres"
    Y no registra el estacionamiento
