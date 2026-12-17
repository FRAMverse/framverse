# Installed vs. available versions of every FRAMverse package
framverse_deps <- function(repos = framverse_repos()) {
  pkgs  <- framverse_packages()
  avail <- utils::available.packages(repos = repos)

  installed <- vapply(pkgs, function(p) {
    v <- tryCatch(utils::packageVersion(p), error = function(e) NULL)
    if (is.null(v)) NA_character_ else as.character(v)
  }, character(1))

  available <- unname(avail[match(pkgs, rownames(avail)), "Version"])

  behind <- mapply(function(i, a) {
    if (is.na(a)) return(FALSE)          # not found in the repos
    if (is.na(i)) return(TRUE)           # not installed
    package_version(a) > package_version(i)
  }, installed, available)

  data.frame(package = pkgs, installed = unname(installed),
             available = available, behind = unname(behind),
             stringsAsFactors = FALSE)
}

#' Update FRAMverse packages
#'
#' Checks every FRAMverse package against the FRAMverse R-universe and prints
#' the code to install the ones that are missing or out of date. Packages
#' can't be safely updated while they are loaded, so run the printed code in
#' a fresh R session.
#'
#' @param repos Repositories to check. Defaults to [framverse_repos()].
#' @return Invisibly, a data frame of the packages that need updating.
#' @export
#' @examples
#' \dontrun{
#' framverse_update()
#' }
framverse_update <- function(repos = framverse_repos()) {
  deps <- framverse_deps(repos)
  behind <- deps[deps$behind, ]

  if (nrow(behind) == 0) {
    cli::cli_alert_success("All framverse packages are up to date.")
    return(invisible(behind))
  }

  cli::cli_text("The following packages are missing or out of date:")
  cli::cli_bullets(pkg_lines(behind))
  cli::cli_text("")
  cli::cli_text("Restart R, then run:")
  repos_code <- paste0('"', repos, '"', collapse = ", ")
  pkgs_code  <- paste0('"', behind$package, '"', collapse = ", ")
  cli::cat_line(sprintf("install.packages(c(%s),\n  repos = c(%s))", pkgs_code, repos_code))

  invisible(behind)
}

#' Report on the state of your FRAMverse installation
#'
#' Lists every FRAMverse package with its installed and available version.
#'
#' @inheritParams framverse_update
#' @return Invisibly, a data frame with one row per package.
#' @export
#' @examples
#' \dontrun{
#' framverse_sitrep()
#' }
framverse_sitrep <- function(repos = framverse_repos()) {
  deps <- framverse_deps(repos)
  cli::cli_h2("framverse packages")
  cli::cli_bullets(pkg_lines(deps))
  if (any(deps$behind)) {
    cli::cli_text("")
    cli::cli_alert_info("Run {.fn framverse_update} to update.")
  }
  invisible(deps)
}

pkg_lines <- function(df) {
  installed <- ifelse(is.na(df$installed), "not installed", paste("installed", df$installed))
  available <- ifelse(is.na(df$available), "not found in repos", paste("available", df$available))
  status <- ifelse(df$behind, "!", ifelse(is.na(df$available), "x", "v"))
  lines <- sprintf("{.pkg %s}: %s, %s", df$package, installed, available)
  names(lines) <- status
  lines
}
