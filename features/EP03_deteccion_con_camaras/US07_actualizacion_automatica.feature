@EP03 @US07
Característica: US07 – Actualizar automáticamente la disponibilidad en la aplicación
  Como conductor,
  quiero que la disponibilidad que veo refleje lo que detectan las cámaras,
  para confiar en que el dato es actual.

  @PA-US07-01 @CA-07-1 @CA-07-2 @principal
  Escenario: Reflejar la salida de un vehículo
    Dado un estacionamiento que muestra 8 espacios libres
    Cuando la cámara detecta que un vehículo salió
    Entonces la aplicación muestra 9 espacios libres en un máximo de 60 segundos
    Y la hora de actualización se renueva

  @PA-US07-02 @CA-07-3 @excepcion
  Escenario: Falla al publicar el cambio
    Dado que la actualización hacia la aplicación falla
    Cuando el conductor consulta el estacionamiento
    Entonces ve el último dato con su hora real
    Y no ve una hora de actualización nueva
