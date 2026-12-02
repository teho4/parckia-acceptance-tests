@EP05 @US12
Característica: US12 – Registrar una cuenta de encargado y acceder a ella
  Como encargado,
  quiero acceder con una cuenta propia,
  para que solo yo pueda modificar los datos de mi estacionamiento.

  @PA-US12-01 @CA-12-1 @principal
  Escenario: Acceso con credenciales válidas
    Dado un encargado con cuenta registrada
    Cuando ingresa su correo y contraseña correctos
    Entonces accede al panel de sus estacionamientos

  @PA-US12-02 @CA-12-2 @excepcion
  Escenario: Contraseña incorrecta
    Dado un encargado con cuenta registrada
    Cuando ingresa una contraseña incorrecta
    Entonces el sistema muestra "Credenciales incorrectas"
    Y no revela si falló el correo o la contraseña

  @PA-US12-03 @CA-12-3 @excepcion
  Escenario: Bloqueo tras 5 intentos fallidos
    Dado que el encargado registró los siguientes intentos fallidos consecutivos:
      | intento | correo                 | resultado |
      | 1       | marco@parckia.pe       | fallido   |
      | 2       | marco@parckia.pe       | fallido   |
      | 3       | marco@parckia.pe       | fallido   |
      | 4       | marco@parckia.pe       | fallido   |
      | 5       | marco@parckia.pe       | fallido   |
    Cuando intenta acceder una sexta vez, incluso con credenciales correctas
    Entonces el sistema bloquea temporalmente el acceso e informa el bloqueo

  @PA-US12-04 @CA-12-4 @excepcion
  Escenario: Edición sin sesión
    Dado que no hay una sesión iniciada
    Cuando se intenta registrar o editar un estacionamiento
    Entonces el sistema redirige al inicio de sesión
    Y no se modifica ningún dato

  @PA-US12-05 @CA-12-4 @alternativo
  Escenario: Conductor sin registro
    Dado un conductor sin cuenta
    Cuando consulta estacionamientos cercanos
    Entonces puede ver los resultados sin registrarse

  @PA-US12-06 @CA-12-1 @CA-12-3 @valor_limite
  Escenario: Quinto intento correcto tras cuatro fallos
    Dado que el encargado falló 4 veces seguidas
    Cuando ingresa su correo y contraseña correctos en el quinto intento
    Entonces accede al panel de sus estacionamientos
    Y el acceso no se bloquea
