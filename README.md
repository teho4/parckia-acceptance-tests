# ParckIA – Pruebas de Aceptación (BDD / Gherkin)

Repositorio público de especificaciones ejecutables en Gherkin (`# language: es`) para el proyecto **ParckIA** (*Aplicativo móvil de búsqueda de estacionamientos con consulta de disponibilidad*).

## Estructura del repositorio

```text
features/
├── EP01_busqueda_y_comparacion/
│   ├── US01_mapa_estacionamientos_cercanos.feature
│   ├── US04_comparar_estacionamientos.feature
│   └── US05_horario_tarifa_direccion.feature
├── EP02_disponibilidad_confiable/
│   ├── US02_consultar_disponibilidad.feature
│   ├── US03_hora_de_actualizacion.feature
│   └── US08_disponibilidad_no_confiable.feature
├── EP03_deteccion_con_camaras/
│   ├── US06_deteccion_con_camaras.feature
│   └── US07_actualizacion_automatica.feature
├── EP04_gestion_del_estacionamiento/
│   ├── US09_registrar_estacionamiento.feature
│   ├── US10_panel_de_ocupacion.feature
│   └── US11_ocupacion_por_franja.feature
└── EP05_confianza_y_calidad/
    ├── US12_cuenta_de_encargado.feature
    ├── US13_aviso_de_privacidad.feature
    ├── US14_tiempo_de_respuesta.feature
    └── US15_proteccion_de_datos.feature
```

## Convenciones de etiquetas (Tags)

- Por épica: `@EP01` .. `@EP05`
- Por historia de usuario: `@US01` .. `@US15`
- Requisitos no funcionales: `@no_funcional` (`US14` y `US15`)
- Por prueba y criterio de aceptación: `@PA-USxx-nn` y `@CA-xx-n`
- Por tipo de escenario: `@principal`, `@alternativo`, `@excepcion`, `@valor_limite`

## Resumen

- **15** archivos `.feature` (13 funcionales y 2 no funcionales)
- **55** escenarios de prueba trazados a **43** criterios de aceptación
