datos_prueba <- data.frame(
  modo = c("A", "A"),
  anio = c(2022, 2023),
  tarifa = c(100, 150)
)

test_that("calcula bien la variación", {
  resultado <- variacion_tarifa(datos_prueba, "A", desde = 2022, hasta = 2023)
  expect_equal(resultado, 50)
  expect_type(resultado, "double")
  expect_length(resultado, 1)
})

test_that("funciona con el dataset tarifas", {
  expect_gt(variacion_tarifa(tarifas, "Colectivo"), 0)
})

test_that("da error con argumentos incorrectos", {
  expect_error(variacion_tarifa("tarifas", "Colectivo"), "data frame")
  expect_error(variacion_tarifa(tarifas, "Avion"), "no est")
  expect_error(variacion_tarifa(tarifas, "Colectivo", desde = 2025, hasta = 2022), "menor")
  expect_error(variacion_tarifa(tarifas, "Colectivo", desde = 2010, hasta = 2025), "disponibles")
})
