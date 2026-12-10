datos_prueba <- data.frame(
  fecha = as.Date(c("2023-01-01", "2023-02-01", "2024-01-01", "2024-02-01")),
  modo = c("A", "A", "A", "A"),
  pasajeros = c(1000000L, 2000000L, 500000L, NA)
)

test_that("suma bien los pasajeros del año e ignora los NA", {
  resultado <- pasajeros_anuales(datos_prueba)
  expect_equal(resultado$pasajeros, c(3, 0.5))

  exacto <- pasajeros_anuales(datos_prueba, en_millones = FALSE)
  expect_equal(exacto$pasajeros, c(3000000, 500000))
})

test_that("devuelve las columnas esperadas, sin NA", {
  resultado <- pasajeros_anuales(pasajeros)
  expect_s3_class(resultado, "data.frame")
  expect_named(resultado, c("modo", "anio", "pasajeros"))
  expect_false(any(is.na(resultado$pasajeros)))
})

test_that("da error con argumentos incorrectos", {
  expect_error(pasajeros_anuales("pasajeros"), "data frame")
  expect_error(pasajeros_anuales(datos_prueba[, c("fecha", "modo")]), "faltan columnas")
  expect_error(pasajeros_anuales(datos_prueba, en_millones = "si"), "TRUE o FALSE")
})
