#' Pasajeros del transporte público por mes y modo
#'
#' Cantidad mensual de pasajeros de colectivo, subte y tren en el Área
#' Metropolitana de Buenos Aires, entre enero de 2022 y diciembre de 2025.
#' El subte no tiene datos en enero y febrero de 2024 (figuran como `NA`).
#'
#' @format Un data frame con 144 filas y 3 columnas:
#' \describe{
#'   \item{fecha}{Primer día del mes.}
#'   \item{modo}{Modo de transporte: "Colectivo", "Subte" o "Tren".}
#'   \item{pasajeros}{Cantidad de pasajeros en el mes.}
#' }
#' @source Datos simulados para practicar, con la estructura de los datos de
#'   transporte (SUBE) de Datos Argentina (<https://datos.gob.ar/>). El
#'   procesamiento está en `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(pasajeros)
"pasajeros"

#' Tarifa mínima del transporte público por año
#'
#' Tarifa mínima en pesos de colectivo, subte y tren en el Área Metropolitana
#' de Buenos Aires, entre 2022 y 2025.
#'
#' @format Un data frame con 12 filas y 3 columnas:
#' \describe{
#'   \item{modo}{Modo de transporte: "Colectivo", "Subte" o "Tren".}
#'   \item{anio}{Año.}
#'   \item{tarifa}{Tarifa mínima, en pesos.}
#' }
#' @source Datos simulados para practicar, con la estructura de los datos de
#'   transporte de Datos Argentina (<https://datos.gob.ar/>). El
#'   procesamiento está en `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(tarifas)
"tarifas"
