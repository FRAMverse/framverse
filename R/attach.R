# Core packages: attached by library(framverse), in this order.
# Every package here must also be listed under Imports in DESCRIPTION.
core <- c("framrsquared", "TAMMsupport", "excelsior", "framqaqc", "framrosetta", "xldiff")

core_unloaded <- function() {
  core[!paste0("package:", core) %in% search()]
}

# Attach from the same library a package's namespace was loaded from,
# so we never mix two installed copies of one package.
same_library <- function(pkg) {
  loc <- if (pkg %in% loadedNamespaces()) dirname(getNamespaceInfo(pkg, "path"))
  library(pkg, lib.loc = loc, character.only = TRUE, warn.conflicts = FALSE)
}

framverse_attach <- function() {
  to_load <- core_unloaded()
  suppressPackageStartupMessages(lapply(to_load, same_library))
  invisible(to_load)
}

framverse_attach_message <- function(to_load) {
  if (length(to_load) == 0) return(NULL)

  header <- cli::rule(
    left  = cli::style_bold("Attaching core framverse packages"),
    right = paste0("framverse ", utils::packageVersion("framverse"))
  )
  versions <- vapply(to_load, function(p) as.character(utils::packageVersion(p)), character(1))
  lines <- paste0(cli::col_green(cli::symbol$tick), " ",
                  cli::col_blue(format(to_load)), " ", versions)
  footer <- cli::col_grey("Use framverse_update() to check for updates.")

  paste(c(header, lines, footer), collapse = "\n")
}
