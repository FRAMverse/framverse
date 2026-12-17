# Imports that are helpers for this package, not members of the FRAMverse
helper_pkgs <- c("cli", "utils")

#' List all packages in the FRAMverse
#'
#' The FRAMverse is every package listed under `Imports` in this package's
#' DESCRIPTION file (other than helper packages framverse itself uses).
#'
#' @param include_self Include framverse in the list?
#' @return A character vector of package names.
#' @export
#' @examples
#' framverse_packages()
framverse_packages <- function(include_self = TRUE) {
  imports <- utils::packageDescription("framverse")$Imports
  pkgs <- strsplit(imports, ",")[[1]]
  pkgs <- trimws(gsub("\\(.*\\)", "", pkgs))   # drop version requirements
  pkgs <- setdiff(pkgs[nzchar(pkgs)], helper_pkgs)
  if (include_self) pkgs <- c(pkgs, "framverse")
  pkgs
}

#' Repositories that FRAMverse packages are installed from
#'
#' The FRAMverse R-universe plus CRAN (for dependencies). Use it with
#' `install.packages()`, or set it for your session with
#' `options(repos = framverse_repos())`.
#'
#' @return A named character vector of repository URLs.
#' @export
#' @examples
#' framverse_repos()
framverse_repos <- function() {
  c(framverse = "https://framverse.r-universe.dev",
    CRAN      = "https://cloud.r-project.org")
}
