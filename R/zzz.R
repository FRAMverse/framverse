.onAttach <- function(...) {
  attached <- framverse_attach()
  msg <- framverse_attach_message(attached)
  if (!is.null(msg)) packageStartupMessage(msg)
}
