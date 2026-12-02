@EP05 @US15 @no_funcional
Característica: US15 – Proteger las imágenes y los datos de las cámaras
  Como encargado,
  quiero que las imágenes se usen solo para contar espacios,
  para cumplir con la normativa de protección de datos personales y reducir el rechazo a las cámaras.

  @PA-US15-01 @CA-15-1 @principal
  Escenario: El conductor no accede a imágenes
    Dado un estacionamiento con cámaras en funcionamiento
    Cuando un conductor consulta su detalle
    Entonces no ve ninguna imagen de las cámaras
    Y solo ve el estado de disponibilidad

  @PA-US15-02 @CA-15-2 @excepcion
  Escenario: Panel protegido por sesión
    Dado que no hay una sesión iniciada
    Cuando alguien intenta abrir el panel de un estacionamiento
    Entonces el sistema solicita iniciar sesión y no muestra datos

  @PA-US15-03 @CA-15-3 @excepcion
  Escenario: Instalación bloqueada sin revisión normativa
    Dado que la revisión de la normativa de protección de datos no está completa
    Cuando se intenta instalar el sistema en un estacionamiento real
    Entonces la instalación no se autoriza
    Y queda registrada como pendiente
