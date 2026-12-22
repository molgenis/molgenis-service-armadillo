# Setup
test_name <- "researcher-login"
table <- "2_1-core-1_0/nonrep"
object <- "nonrep"
variables <- "coh_country"

test_that("researcher login", {
  do_skip_test(test_name)
  full_table <- sprintf("%s/%s", release_env$project1, table)
  logindata <- suppressWarnings(create_dsi_builder(table = full_table))
  release_env$conns <- tryCatch(
    datashield.login(logins = logindata, symbol = object, variables = variables, assign = TRUE),
    error = function(e) {
      release_env$login_failed <- paste("Researcher login failed:", conditionMessage(e))
      stop(e)
    }
  )
  expect_true(!is.null(release_env$conns))

  result <- ds.ls(datasources = release_env$conns)
  expect_equal(result[[1]]$objects.found, c(object))
})
