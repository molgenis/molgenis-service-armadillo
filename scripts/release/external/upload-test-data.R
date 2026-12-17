upload_test_data <- function(url, tester) {
  MolgenisArmadillo::armadillo.login(url)
  MolgenisArmadillo::armadillo.create_project("releasetest", users = tester)
  MolgenisArmadillo::armadillo.upload_table(
    "releasetest", "test", datasets::mtcars, name = "mtcars"
  )
}
