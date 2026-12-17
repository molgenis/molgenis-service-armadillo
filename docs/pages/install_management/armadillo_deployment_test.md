---
title: "Testing an Armadillo deployment"
---

These tests check that a deployment works, whoever hosts it. For firewall, certificate and password checks, see the [security checklist](armadillo_security_checklist.md).

# 1. Admin testing

This needs the admin password for the server.

1. Go to `<server URL>` in the browser and log in to the Armadillo UI with the admin username and password. Check that you can see the projects and users pages, and add yourself as an **admin** user with your institutional email.

2. Log out, log back in using institutional login with this email address, and check that you can see the projects and users pages.

3. Install the client package if you don't have it, then check that you can fetch a token by running the following in R:

    ```r
    install.packages("MolgenisArmadillo", repos = "https://cloud.r-project.org")
    token <- MolgenisArmadillo::armadillo.get_token("<server URL>")
    nchar(token) > 0
    ```

4. Remove yourself as a user if you should not keep admin access.

# 2. Researcher testing

For any server, including external deployments. This does not need admin access.

## Set up (once only)

Follow one of the two options.

### Option A: CAS

1. Log in to the CAS, select 'minimal default' and click on the RStudio icon.

2. Open a new terminal (**Tools > Terminal > New Terminal**).

3. Get the test scripts:

    ```bash
    cd ~
    git clone https://github.com/molgenis/molgenis-service-armadillo
    cd ~/molgenis-service-armadillo/scripts/release
    ```

4. Install the packages. This should end with "All packages are installed", with no warnings about failed installs:

    ```bash
    unset R_LIBS_USER R_LIBS_SITE R_HOME
    mkdir -p ~/R/x86_64-conda-linux-gnu-library/4.5
    export CRAN_REPO=https://packagemanager.posit.co/cran/__linux__/noble/2026-11-30
    ./install_release_script_dependencies.R --default-only
    ```

5. Change R setting so that RStudio can open the login page in the browser:

    ```bash
    echo 'R_BROWSER=${BROWSER}' >> ~/.Renviron
    ```

### Option B: your own machine

You need R, RStudio and git, and network access to the server you are testing.

1. Get the test scripts:

    ```bash
    cd ~
    git clone https://github.com/molgenis/molgenis-service-armadillo
    cd ~/molgenis-service-armadillo/scripts/release
    ```

2. Install the packages. This should end with "All packages are installed", with no warnings about failed installs:

    ```bash
    ./install_release_script_dependencies.R --default-only
    ```

## Test

1. Open RStudio in the environment you set up. In the R **Console**, check that you can fetch a token:

    ```r
    token <- MolgenisArmadillo::armadillo.get_token("<server URL>")
    nchar(token) > 0
    ```

2. Ask the data manager to add you as a user on Armadillo, and to create a test project and folder containing synthetic data. They can do this by running the following in R:

    ```r
    source("https://raw.githubusercontent.com/molgenis/molgenis-service-armadillo/master/scripts/release/external/upload-test-data.R")
    upload_test_data("<server URL>", "<your institutional email>")
    ```

3. Run the following in the R **Console** to log in, assign the dataset and get the column names:

    ```r
    source("~/molgenis-service-armadillo/scripts/release/external/check-access.R")
    check_access("<server URL>")
    ```

4. Check that the assignment succeeds and that the column names are:

    ```
    mpg cyl disp hp drat wt qsec vs am gear carb
    ```

5. Ask the data manager to delete the `releasetest` project and remove you as a user.
