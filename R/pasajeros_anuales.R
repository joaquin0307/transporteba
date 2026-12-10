#' Pasajeros anuales por modo de transporte
#'
#' Suma los pasajeros de cada modo de transporte en cada año.
#'
#' @param datos Un data frame con la estructura de [pasajeros]. Tiene que
#'   tener las columnas `fecha`, `modo` y `pasajeros`.
#' @param en_millones `TRUE` o `FALSE`. Si es `TRUE` (por defecto), el total
#'   se expresa en millones de pasajeros. Si es `FALSE`, en cantidad exacta.
#'
#' @return Un data frame con las columnas `modo`, `anio` y `pasajeros`,
#'   ordenado por `modo` y `anio`. Los meses sin datos no se suman.
#'
#' @examples
#' pasajeros_anuales(pasajeros)
#' pasajeros_anuales(pasajeros, en_millones = FALSE)
#'
#' @export
pasajeros_anuales <- function(datos, en_millones = TRUE) {
  # Problema 1 (resuelto): validación de argumentos
  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  columnas <- c("fecha", "modo", "pasajeros")
  if (!all(columnas %in% names(datos))) {
    cli::cli_abort(c(
      "A {.arg datos} le faltan columnas.",
      "i" = "Tiene que tener las columnas {.field {columnas}}."
    ))
  }

  if (!is.logical(en_millones) || length(en_millones) != 1 ||
      is.na(en_millones)) {
    cli::cli_abort("{.arg en_millones} debe ser TRUE o FALSE.")
  }

  resultado <- datos |>
    dplyr::mutate(anio = lubridate::year(fecha)) |>
    dplyr::group_by(modo, anio) |>
    # Problema 2 (resuelto): suma el total anual e ignora los meses sin datos.
    # Se pasa a numérico antes de sumar porque el total anual del colectivo
    # supera el máximo de un número entero en R y daría NA.
    dplyr::summarise(
      pasajeros = sum(as.numeric(pasajeros), na.rm = TRUE),
      .groups = "drop"
    )

  # Problema 3 (resuelto): divide por un millón
  if (en_millones) {
    resultado <- resultado |>
      dplyr::mutate(pasajeros = pasajeros / 1000000)
  }

  # Problema 4 (resuelto): ordena por modo y anio
  resultado |>
    dplyr::arrange(modo, anio)
}
