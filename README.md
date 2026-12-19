# Gym App

Aplicación iOS desarrollada con SwiftUI y MVVM para consultar ejercicios de wger y guardar una rutina personal en Cloud Firestore.

## Funcionalidades

* Consulta de ejercicios por categoría desde la API pública de wger.
* Estados de carga, error y datos, con opción para reintentar.
* Navegación al detalle de cada ejercicio.
* Guardado de ejercicios en la colección `routine`.
* Prevención de duplicados mediante consulta por `exerciseId`.
* Actualización de la rutina mediante `addSnapshotListener`.
* Retiro del listener al salir de la pantalla.

## Estructura

* `Models`: modelos de datos.
* `Services`: acceso a la API y a Firestore.
* `ViewModels`: lógica de presentación.
* `Views`: pantallas y componentes.
* `Data`: datos de ejemplo para previews.

## Integrantes

|Código|Apellidos y nombres|
|-|-|
|i201811779|Danfer Huamani|




