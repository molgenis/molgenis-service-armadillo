library(DSI)
library(DSMolgenisArmadillo)
library(dsBaseClient)

check_access <- function(url) {
  builder <- newDSLoginBuilder()
  builder$append(
    server = "armadillo",
    url = url,
    token = MolgenisArmadillo::armadillo.get_token(url),
    driver = "ArmadilloDriver",
    profile = "default"
  )
  conns <- datashield.login(builder$build())
  on.exit(datashield.logout(conns))
  datashield.assign.table(conns, "mtcars", "releasetest/test/mtcars")
  ds.colnames("mtcars", datasources = conns)
}
