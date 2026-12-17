# Report on the state of your FRAMverse installation

Lists every FRAMverse package with its installed and available version.

## Usage

``` r
framverse_sitrep(repos = framverse_repos())
```

## Arguments

- repos:

  Repositories to check. Defaults to
  [`framverse_repos()`](https://framverse.github.io/framverse/reference/framverse_repos.md).

## Value

Invisibly, a data frame with one row per package.

## Examples

``` r
if (FALSE) { # \dontrun{
framverse_sitrep()
} # }
```
