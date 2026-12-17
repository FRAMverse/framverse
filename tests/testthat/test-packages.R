test_that("every core package is a FRAMverse package", {
  expect_true(all(core %in% framverse_packages()))
})

test_that("helper packages are not listed as FRAMverse packages", {
  expect_false(any(helper_pkgs %in% framverse_packages()))
})

test_that("framverse_packages() can leave out framverse itself", {
  expect_false("framverse" %in% framverse_packages(include_self = FALSE))
})
