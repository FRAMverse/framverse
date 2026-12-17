# framverse

The framverse is a set of R packages for working with the Fishery
Regulation Assessment Model (FRAM) and related tools. This package
installs them all in one step and loads the core packages with
[`library(framverse)`](https://framverse.github.io/framverse/).

## Installation

``` r

install.packages("framverse",
  repos = c("https://framverse.r-universe.dev", "https://cloud.r-project.org"))
```

To make updates and future installs easier, add the FRAMverse repository
to your `.Rprofile` (open it with `usethis::edit_r_profile()`):

``` r

options(repos = c(
  framverse = "https://framverse.r-universe.dev",
  CRAN      = "https://cloud.r-project.org"))
```

## Usage

[`library(framverse)`](https://framverse.github.io/framverse/) attaches
the core packages:

- [framrsquared](https://framverse.github.io/framrsquared/): interface
  with FRAM databases.
- [TAMMsupport](https://cbedwards-dfw.github.io/TAMMsupport/): work with
  Terminal Area Management Module (TAMM) files.
- [excelsior](https://cbedwards-dfw/excelsior/): work with structured
  excel workbooks.
- [framqaqc](https://FRAMverse/framqaqc/): compare FRAM databases run
  with different FRAM executables.
- [framrosetta](https://FRAMverse/framrosetta/): Look Up Tables to
  translate between FRAM, PSC stocks, RMIS.
- [xldiff](https://cbedwards-dfw/xldiff): compare excel files
  cell-by-cell to identify changes

Check for updates with
[`framverse_update()`](https://framverse.github.io/framverse/reference/framverse_update.md),
and see what you have installed with
[`framverse_sitrep()`](https://framverse.github.io/framverse/reference/framverse_sitrep.md).
