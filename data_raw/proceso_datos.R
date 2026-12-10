# Proceso de datos -------------------------------------------------------------
# Crea los datasets `pasajeros` y `tarifas` a partir de los archivos
# originales de data_raw y los agrega al paquete.
# Se corre desde la carpeta del proyecto: source("data_raw/proceso_datos.R")

# 1. Pasajeros -------------------------------------------------------------------
# El archivo está separado por ";", los números usan el punto como separador
# de miles ("173.716.996") y los faltantes dicen "sin datos".
# readr::locale(grouping_mark = ".") y readr::col_number() leen bien esos
# números: https://readr.tidyverse.org/reference/locale.html
pasajeros_crudo <- readr::read_delim(
  "data_raw/pasajeros-sube.csv",
  delim = ";",
  na = "sin datos",
  locale = readr::locale(grouping_mark = "."),
  col_types = readr::cols(CANTIDAD = readr::col_number())
)

# Datos faltantes: el Subte no tiene datos en enero y febrero de 2024.
# Quedan como NA. Lo revisamos con: dplyr::filter(pasajeros_crudo, is.na(CANTIDAD))

# Revisamos los modos con dplyr::count(pasajeros_crudo, MODO): aparecen
# "COLECTIVO", "Colectivo", "SUBTE", "Subte", "TREN" y "Tren " (con espacio).
pasajeros <- pasajeros_crudo |>
  dplyr::mutate(
    fecha = lubridate::my(MES),
    modo = dplyr::case_when(
      MODO %in% c("COLECTIVO", "Colectivo") ~ "Colectivo",
      MODO %in% c("SUBTE", "Subte") ~ "Subte",
      MODO %in% c("TREN", "Tren ") ~ "Tren"
    ),
    pasajeros = as.integer(CANTIDAD)
  ) |>
  dplyr::select(fecha, modo, pasajeros)
# 2. Tarifas ---------------------------------------------------------------------
tarifas_crudo <- readr::read_csv("data_raw/tarifas.csv", show_col_types = FALSE)

# El archivo tiene una columna por año: lo pasamos a formato largo.
# Los modos vienen en mayúscula ("COLECTIVO"): los recodificamos para que sean
# iguales a los del dataset pasajeros.
# La tarifa viene como texto con "$" y coma decimal ("$ 52,96"):
# readr::parse_number() extrae el número, y con locale(decimal_mark = ",") le
# indicamos que la coma es el separador decimal:
# https://readr.tidyverse.org/reference/parse_number.html
tarifas <- tarifas_crudo |>
  tidyr::pivot_longer(
    cols = -modo_transporte,
    names_to = "anio",
    values_to = "tarifa"
  ) |>
  dplyr::mutate(
    modo = dplyr::case_when(
      modo_transporte == "COLECTIVO" ~ "Colectivo",
      modo_transporte == "SUBTE" ~ "Subte",
      modo_transporte == "TREN" ~ "Tren"
    ),
    anio = as.integer(anio),
    tarifa = readr::parse_number(
      tarifa,
      locale = readr::locale(decimal_mark = ",")
    )
  ) |>
  dplyr::select(modo, anio, tarifa)
# 3. Agregar los datasets al paquete ---------------------------------------------
usethis::use_data(pasajeros, tarifas, overwrite = TRUE)
