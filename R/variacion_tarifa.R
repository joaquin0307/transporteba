variacion_tarifa <- function(datos, modo_elegido, desde = 2022, hasta = 2025) {

  if (!is.data.frame(datos)) {
    stop("'datos' debe ser un data.frame.")
  }

  if (!modo_elegido %in% datos$modo) {
    stop("'modo_elegido' no esta en los datos.")
  }

  if (!is.numeric(desde) || !is.numeric(hasta) || desde >= hasta) {
    stop("'desde' y 'hasta' deben ser numeros y 'desde' debe ser menor que 'hasta'.")
  }

  tarifa_desde <- datos |>
    dplyr::filter(modo == modo_elegido, anio == desde) |>
    dplyr::pull(tarifa)

  tarifa_hasta <- datos |>
    dplyr::filter(modo == modo_elegido, anio == hasta) |>
    dplyr::pull(tarifa)

  (tarifa_hasta - tarifa_desde) / tarifa_desde * 100
}
