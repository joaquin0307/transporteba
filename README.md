
<!-- README.md se genera a partir de README.Rmd. Editar este archivo. -->

# transporteba

<!-- badges: start -->

[![R-CMD-check](https://github.com/joaquin0307/transporteba/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/joaquin0307/transporteba/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`transporteba` es un paquete de R para analizar el transporte público
del Área Metropolitana de Buenos Aires. Incluye dos conjuntos de datos,
`pasajeros` (pasajeros por mes de colectivo, subte y tren) y `tarifas`
(tarifa mínima de cada modo por año), y dos funciones:

| Función | Qué hace |
|----|----|
| `pasajeros_anuales()` | Suma los pasajeros de cada modo en cada año, en millones o en cantidad exacta. |
| `variacion_tarifa()` | Calcula el aumento porcentual de la tarifa de un modo entre dos años. |

## Instalación

Se puede instalar la versión en desarrollo desde GitHub:

``` r
# install.packages("devtools")
devtools::install_github("joaquin0307/transporteba")
```

## Ejemplos rápidos

``` r
library(transporteba)
```

Pasajeros por año de cada modo, en millones:

``` r
pasajeros_anuales(pasajeros)
#> # A tibble: 12 × 3
#>    modo       anio pasajeros
#>    <chr>     <dbl>     <dbl>
#>  1 Colectivo  2022     2472.
#>  2 Colectivo  2023     2684.
#>  3 Colectivo  2024     2508.
#>  4 Colectivo  2025     2625.
#>  5 Subte      2022      234.
#>  6 Subte      2023      257.
#>  7 Subte      2024      205.
#>  8 Subte      2025      248.
#>  9 Tren       2022      302.
#> 10 Tren       2023      327.
#> 11 Tren       2024      305.
#> 12 Tren       2025      310.
```

Aumento porcentual de la tarifa del colectivo entre 2022 y 2025:

``` r
variacion_tarifa(tarifas, "Colectivo", desde = 2022, hasta = 2025)
#> [1] 2649.056
```

Para un ejemplo más completo, ver la viñeta:
`vignette("transporte", package = "transporteba")`.

## Uso de IA

Parte del código de este paquete se generó con Claude (Anthropic).
Sesión: <https://claude.ai/share/6cb76866-df35-4009-a013-d80d062b36a6>
