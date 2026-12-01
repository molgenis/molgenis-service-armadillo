#!/usr/bin/env Rscript
cat("


  __  __  ____  _      _____ ______ _   _ _____  _____                                     _ _ _ _
 |  \\/  |/ __ \\| |    / ____|  ____| \\ | |_   _|/ ____|     /\\                            | (_) | |
 | \\  / | |  | | |   | |  __| |__  |  \\| | | | | (___      /  \\   _ __ _ __ ___   __ _  __| |_| | | ___
 | |\\/| | |  | | |   | | |_ |  __| | . ` | | |  \\___ \\    / /\\ \\ | '__| '_ ` _ \\ / _` |/ _` | | | |/ _ \\
 | |  | | |__| | |___| |__| | |____| |\\  |_| |_ ____) |  / ____ \\| |  | | | | | | (_| | (_| | | | | (_) |
 |_|  |_|\\____/|______\\_____|______|_| \\_|_____|_____/  /_/    \\_\\_|  |_| |_| |_|\\__,_|\\__,_|_|_|_|\\___/

  _____      _                       _            _
 |  __ \\    | |                     | |          | |
 | |__) |___| | ___  __ _ ___  ___  | |_ ___  ___| |_
 |  _  // _ \\ |/ _ \\/ _` / __|/ _ \\ | __/ _ \\/ __| __|
 | | \\ \\  __/ |  __/ (_| \\__ \\  __/ | ||  __/\\__ \\ |_
 |_|  \\_\\___|_|\\___|\\__,_|___/\\___|  \\__\\___||___/\\__|


")
cat("Installing dependencies for release test\n")
if (!"cli" %in% installed.packages()) {
  install.packages("cli", repos = "https://cloud.r-project.org/")
}
library(cli)
cli_alert_info("Installing packages")

default_only <- "--default-only" %in% commandArgs(trailingOnly = TRUE)
cran_repo <- Sys.getenv("CRAN_REPO", "https://cloud.r-project.org/")
options(HTTPUserAgent = sprintf(
  "R/%s R (%s)", getRversion(),
  paste(getRversion(), R.version$platform, R.version$arch, R.version$os)
))

packages <- c(
  "diffobj", "getPass", "arrow", "jsonlite", "future",
  "RCurl",
  "DSI",
  "resourcer",
  "purrr", 
  "stringr",
  "tibble", 
  "MolgenisArmadillo",
  "DSMolgenisArmadillo",
  "dsTidyverseClient"
)
packages <- c(packages, if (default_only) "dsBaseClient" else c("pak", "devtools"))

install_requirements_from_cran <- function(packages) {
  n_requirements <- length(packages)
  cli_progress_bar("Installing packages", total = n_requirements)
  for (i in 1:n_requirements) {
    pkg <- packages[i]
    if (pkg %in% installed.packages()) {
      cli_alert_info(sprintf("Package [%s] already installed, skipping.", pkg))
    } else {
      cli_alert_info(paste0("Installing ", pkg))
      install.packages(pkg, repos = cran_repo, quiet = TRUE)
    }
    cli_progress_update()
  }
  cli_progress_done()
}
install_requirements_from_cran(packages)

warnings()

if (!default_only) {
  library("devtools")
  pak::pak(c(
    "datashield/dsBaseClient",
    "datashield/dsMediationClient@0.0.3",
    "transbioZI/dsMTLClient@0.9.9",
    "neelsoumya/dsSurvivalClient",
    "isglobal-brge/dsExposomeClient@2.0.8",
    "isglobal-brge/dsOmicsClient@1.0.18"
  ))
}


# check if all packages are installed
cli_alert_success("All packages are installed")
