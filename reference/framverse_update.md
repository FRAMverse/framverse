# Update FRAMverse packages

Checks every FRAMverse package against the FRAMverse R-universe and
prints the code to install the ones that are missing or out of date.
Packages can't be safely updated while they are loaded, so run the
printed code in a fresh R session.

## Usage

``` r
framverse_update(repos = framverse_repos())
```

## Arguments

- repos:

  Repositories to check. Defaults to
  [`framverse_repos()`](https://framverse.github.io/framverse/reference/framverse_repos.md).

## Value

Invisibly, a data frame of the packages that need updating.

## Examples

``` r
if (FALSE) { # \dontrun{
framverse_update()
} # }
```
