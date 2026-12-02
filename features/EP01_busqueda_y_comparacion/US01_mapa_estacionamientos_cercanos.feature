@EP01 @US01
Característica: US01 – Ver estacionamientos cercanos al destino
  Como conductor,
  quiero ingresar mi destino y ver los estacionamientos cercanos en un mapa,
  para decidir dónde estacionar antes de salir o durante el trayecto.

  @PA-US01-01 @CA-01-1 @principal
  Escenario: Mostrar estacionamientos cercanos ordenados
    Dado que existen los siguientes estacionamientos registrados cerca de "Av. Larco 345, Miraflores":
      | nombre              | distancia | estado      |
      | Cochera Larco Plaza | 300 m     | Con espacio |
      | Playa Kennedy       | 600 m     | Casi lleno  |
      | Estacionamiento Sur | 900 m     | Con espacio |
    Cuando el conductor busca el destino "Av. Larco 345, Miraflores"
    Entonces el mapa muestra los 3 estacionamientos ordenados por distancia:
      | orden | nombre              | distancia | indicador   |
      | 1     | Cochera Larco Plaza | 300 m     | Con espacio |
      | 2     | Playa Kennedy       | 600 m     | Casi lleno  |
      | 3     | Estacionamiento Sur | 900 m     | Con espacio |

  @PA-US01-02 @CA-01-1 @valor_limite
  Escenario: Excluir estacionamientos fuera del radio
    Dado que existe un estacionamiento registrado a 1,5 km del destino "Av. Larco 345, Miraflores"
    Cuando el conductor busca ese destino
    Entonces ese estacionamiento no aparece en los resultados

  @PA-US01-03 @CA-01-2 @excepcion
  Escenario: Ofrecer ampliar el radio si no hay resultados
    Dado que no hay estacionamientos registrados dentro de 1 km del destino "Av. Larco 345, Miraflores"
    Cuando el conductor busca ese destino
    Entonces la aplicación muestra el aviso "No hay estacionamientos cerca"
    Y ofrece la opción de ampliar el radio de búsqueda

  @PA-US01-04 @CA-01-3 @alternativo
  Escenario: Buscar sin permiso de ubicación
    Dado que el conductor no autorizó la ubicación del dispositivo
    Cuando escribe manualmente el destino "Av. Larco 345, Miraflores" y solicita la búsqueda
    Entonces la aplicación muestra los estacionamientos cercanos a ese destino

  @PA-US01-05 @CA-01-1 @valor_limite
  Escenario: Estacionamiento en el límite del radio
    Dado que existe un estacionamiento registrado a exactamente 1 km del destino "Av. Larco 345, Miraflores"
    Cuando el conductor busca ese destino
    Entonces ese estacionamiento aparece en los resultados
