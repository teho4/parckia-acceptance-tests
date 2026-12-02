@EP05 @US14 @no_funcional
Característica: US14 – Responder la consulta de disponibilidad en tiempo adecuado
  Como conductor,
  quiero que la consulta se muestre rápido,
  para no perder más tiempo cuando estoy por llegar.

  @PA-US14-01 @CA-14-1 @principal
  Escenario: Medición con 4G
    Dado un conjunto de 100 consultas de prueba con conexión móvil 4G
    Cuando se mide el tiempo hasta mostrar el mapa de estacionamientos cercanos
    Entonces al menos 90 consultas tardan 3 segundos o menos

  @PA-US14-02 @CA-14-2 @excepcion
  Escenario: Consulta sin conexión
    Dado un dispositivo sin conexión a internet
    Cuando el conductor intenta consultar estacionamientos
    Entonces la aplicación avisa que no puede consultar
    Y no muestra datos anteriores como si estuvieran vigentes
