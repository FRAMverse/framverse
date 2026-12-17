# Repositories that FRAMverse packages are installed from

The FRAMverse R-universe plus CRAN (for dependencies). Use it with
[`install.packages()`](https://rdrr.io/r/utils/install.packages.html),
or set it for your session with `options(repos = framverse_repos())`.

## Usage

``` r
framverse_repos()
```

## Value

A named character vector of repository URLs.

## Examples

``` r
framverse_repos()
#>                          framverse                               CRAN 
#> "https://framverse.r-universe.dev"      "https://cloud.r-project.org" 
```
