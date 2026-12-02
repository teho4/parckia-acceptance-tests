@EP05 @US13
Característica: US13 – Informar el uso de cámaras y de datos personales
  Como conductor,
  quiero saber qué información se recoge y cómo se usa,
  para sentir confianza al usar la aplicación y al dejar mi vehículo.

  @PA-US13-01 @CA-13-1 @principal
  Escenario: Aviso en el primer uso
    Dado un conductor que abre la aplicación por primera vez
    Cuando inicia su primer uso
    Entonces ve el aviso de privacidad
    Y se le solicita autorizar la ubicación

  @PA-US13-02 @CA-13-2 @alternativo
  Escenario: Etiqueta en estacionamiento con cámaras
    Dado un estacionamiento con detección por cámaras
    Cuando el conductor ve su detalle
    Entonces ve la etiqueta "Disponibilidad detectada con cámaras"

  @PA-US13-03 @CA-13-3 @alternativo
  Escenario: Uso sin autorizar la ubicación
    Dado un conductor que rechazó el permiso de ubicación
    Cuando escribe el destino "Av. Larco 345, Miraflores" a mano
    Entonces la aplicación muestra estacionamientos cercanos a ese destino
