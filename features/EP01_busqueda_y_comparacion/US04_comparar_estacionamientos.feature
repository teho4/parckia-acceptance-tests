@EP01 @US04
Característica: US04 – Comparar estacionamientos cercanos
  Como conductor,
  quiero comparar las opciones cercanas por distancia y disponibilidad,
  para elegir una sin tener que recorrer varias.

  @PA-US04-01 @CA-04-1 @principal
  Escenario: Ordenar por distancia
    Dado que existen las siguientes opciones cercanas en los resultados:
      | opcion | distancia | estado      | hora_actualizacion |
      | A      | 600 m     | Casi lleno  | 14:08              |
      | B      | 300 m     | Con espacio | 14:10              |
      | C      | 900 m     | Con espacio | 14:05              |
    Cuando el conductor ordena la lista por distancia
    Entonces la lista queda ordenada como "B, A, C"
    Y cada opción muestra su distancia, su estado y la hora de actualización

  @PA-US04-02 @CA-04-1 @CA-04-3 @excepcion
  Escenario: Ordenar por disponibilidad con una opción desactualizada
    Dado que existen las siguientes opciones cercanas en los resultados:
      | opcion | espacios_libres | vigencia              |
      | A      | 30              | vigente               |
      | B      | 5               | vigente               |
      | C      | 0               | sin_info_reciente     |
    Cuando el conductor ordena la lista por disponibilidad
    Entonces la lista queda en el orden "A, B, C"

  @PA-US04-03 @CA-04-2 @alternativo
  Escenario: Lista con una sola opción
    Dado que solo hay un estacionamiento dentro del radio
    Cuando el conductor ve los resultados
    Entonces la opción se muestra sin controles de ordenamiento
