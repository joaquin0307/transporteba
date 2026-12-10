#' Pasajeros anuales
#'
#' Calcula pasajeros.
#'
#' @param datos datos
#'
#' @export
pasajeros_anuales <- function(datos, en_millones = TRUE) {
  # Problema 1: no hay validación de argumentos (datos debe ser un data
  # frame con las columnas fecha, modo y pasajeros; en_millones debe ser
  # TRUE o FALSE)

  resultado <- datos |>
    dplyr::mutate(anio = lubridate::year(fecha)) |>
    dplyr::group_by(modo, anio) |>
    # Problema 2: calcula el promedio en lugar del total de pasajeros del año,
    # y no tiene en cuenta los meses sin datos
    dplyr::summarise(pasajeros = mean(pasajeros), .groups = "drop")

  # Problema 3: cuando en_millones es TRUE debería dividir por un millón,
  # pero divide por mil
  if (en_millones) {
    resultado <- resultado |>
      dplyr::mutate(pasajeros = pasajeros / 1000)
  }

  # Problema 4: no ordena el resultado por modo y anio
  resultado
}
