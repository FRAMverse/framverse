# List all packages in the FRAMverse

The FRAMverse is every package listed under `Imports` in this package's
DESCRIPTION file (other than helper packages framverse itself uses).

## Usage

``` r
framverse_packages(include_self = TRUE)
```

## Arguments

- include_self:

  Include framverse in the list?

## Value

A character vector of package names.

## Examples

``` r
framverse_packages()
#> [1] "framrsquared" "TAMMsupport"  "excelsior"    "framqaqc"     "framrosetta" 
#> [6] "xldiff"       "framverse"   
```
