@EP03 @US06
Característica: US06 – Detectar la ocupación con cámaras
  Como encargado,
  quiero que el sistema detecte automáticamente los espacios ocupados y libres,
  para no tener que contarlos a mano.

  @PA-US06-01 @CA-06-1 @principal
  Escenario: Calcular ocupados y libres
    Dado una cámara con 20 espacios configurados y 12 espacios con vehículo
    Cuando el sistema procesa la imagen
    Entonces calcula 12 espacios ocupados
    Y calcula 8 espacios libres

  @PA-US06-02 @CA-06-3 @excepcion
  Escenario: Pérdida de conexión de la cámara
    Dado que la cámara reportaba 8 espacios libres
    Cuando la cámara pierde conexión
    Entonces el sistema conserva el dato de 8 espacios libres
    Y lo marca como no confiable
    Y avisa al encargado

  @PA-US06-03 @CA-06-3 @excepcion
  Escenario: Imagen sin reconocimiento por poca luz
    Dado que la imagen es demasiado oscura para reconocer vehículos
    Cuando el sistema intenta procesarla
    Entonces conserva el último dato como no confiable
    Y avisa al encargado

  @PA-US06-04 @CA-06-2 @valor_limite
  Esquema del escenario: Precisión en el umbral del piloto
    Dado que en la prueba piloto de dos semanas se hicieron <verificaciones> verificaciones por muestreo
    Cuando <coincidencias> verificaciones coinciden con el conteo real
    Entonces la precisión calculada es del <porcentaje> %
    Y el resultado del umbral del 70 % es "<cumplimiento>"

    Ejemplos:
      | verificaciones | coincidencias | porcentaje | cumplimiento |
      | 20             | 14            | 70         | cumple       |
      | 20             | 13            | 65         | no cumple    |
