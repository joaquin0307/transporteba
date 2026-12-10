#' Variación de la tarifa entre dos años
#'
#' Calcula cuánto aumentó (en porcentaje) la tarifa mínima de un modo de
#' transporte entre dos años.
#'
#' @param datos Un data frame con la estructura de [tarifas]. Tiene que tener
#'   las columnas `modo`, `anio` y `tarifa`.
#' @param modo_elegido Modo de transporte: `"Colectivo"`, `"Subte"` o `"Tren"`.
#' @param desde Año inicial. Por defecto 2022.
#' @param hasta Año final, mayor que `desde`. Por defecto 2025.
#'
#' @return Un número con la variación porcentual de la tarifa entre `desde` y
#'   `hasta`.
#'
#' @examples
#' variacion_tarifa(tarifas, "Colectivo")
#' variacion_tarifa(tarifas, "Subte", desde = 2024, hasta = 2025)
#'
#' @export
variacion_tarifa <- function(datos, modo_elegido, desde = 2022, hasta = 2025) {

  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  if (!modo_elegido %in% datos$modo) {
    cli::cli_abort(c(
      "{.arg modo_elegido} no est\u00e1 en los datos.",
      "x" = "Recibi\u00f3 {.val {modo_elegido}}.",
      "i" = "Los modos disponibles son {.val {unique(datos$modo)}}."
    ))
  }

  if (!is.numeric(desde) || !is.numeric(hasta) || desde >= hasta) {
    cli::cli_abort(c(
      "{.arg desde} y {.arg hasta} deben ser n\u00fameros y {.arg desde} debe ser menor que {.arg hasta}.",
      "x" = "Recibi\u00f3 desde = {.val {desde}} y hasta = {.val {hasta}}."
    ))
  }

  if (!desde %in% datos$anio || !hasta %in% datos$anio) {
    cli::cli_abort(c(
      "{.arg desde} y {.arg hasta} tienen que ser a\u00f1os que est\u00e9n en los datos.",
      "i" = "Los a\u00f1os disponibles son {.val {unique(datos$anio)}}."
    ))
  }

  tarifa_desde <- datos |>
    dplyr::filter(modo == modo_elegido, anio == desde) |>
    dplyr::pull(tarifa)

  tarifa_hasta <- datos |>
    dplyr::filter(modo == modo_elegido, anio == hasta) |>
    dplyr::pull(tarifa)

  (tarifa_hasta - tarifa_desde) / tarifa_desde * 100
}
