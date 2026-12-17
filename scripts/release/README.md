# Release test

In this folder you can run the release test script.

To test a deployment without the release test, see [Testing a deployment](../../docs/pages/install_management/armadillo_deployment_test.md).

It needs R requirements and a dot-env file

## Once

You need to run

```bash
./install_release_script_dependencies.R
```

to install the required dependencies.

## Run

You can now run

```bash
./release-test.R
```

### Use .env file
- Copy the `dev.dist.env` to `.env`
- Fill in some or all parts
- Toggle the `interactive` to `n` or `y` to let the script wait for manual checks.
- If you want to test as a researcher (not just in admin) ensure that you have added your email address to 'OIDC_EMAIL'
- Specify tests you want to skip by adding them to the SKIP_TESTS in the .env file.
Specify the test name to skip, separated by commas with no spaces.
Eg: SKIP_TESTS=dsMediation,dsSurvival

Valid test names: dm-login, create-test-project, upload-data, setup-resources,
manual-test, set-researcher-access, researcher-login, verify-profile, assigning,
verify-resources, dsBase, dsMediation, dsSurvival, dsMTLBase, dsExposome, dsOmics,
dsTidyverse, remove-data, basic-auth

## Running the release test from the CAS

The release test needs admin access, so only run it against servers we host.

### Set up (once only)

1. Log in to the CAS, select 'minimal default' and click on the RStudio icon.

2. Open a new terminal (**Tools > Terminal > New Terminal**).

3. Get the release test:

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

5. Change R setting so that RStudio can open the login page in the browser when we run the release test:

   ```bash
   echo 'R_BROWSER=${BROWSER}' >> ~/.Renviron
   ```

6. Create the .env file based on the template:

   ```bash
   cp -i dev.env.dist .env
   chmod 600 .env
   ```

7. Open it from the R **Console** (not the terminal):

   ```r
   file.edit("~/molgenis-service-armadillo/scripts/release/.env")
   ```

   Set these lines and save:

   ```
   INTERACTIVE=N
   OIDC_EMAIL=<your UMCG email>
   PROFILE=default
   SKIP_TESTS=dsMediation,dsSurvival,dsMTLBase,dsExposome,dsOmics,ds-exposome,ds-omics
   ```

### Testing newly installed server

1. Log in to the Armadillo UI as admin and add yourself as an **admin** user with your UMCG email.

2. Log out of Armadillo, and log back in using institutional login with this email address.

3. Log in to the CAS, select 'minimal default', click on the RStudio icon and open a new terminal.

4. In the R **Console**, open the settings file:

   ```r
   file.edit("~/molgenis-service-armadillo/scripts/release/.env")
   ```

   Set these lines for the server you are testing and save:

   ```
   ARMADILLO_URL=<server to test>
   ADMIN_PASSWORD=<admin password for that server>
   ```

5. In the terminal, get the latest tests and run them:

   ```bash
   cd ~/molgenis-service-armadillo/scripts/release
   git checkout master
   git pull
   unset R_LIBS_USER R_LIBS_SITE R_HOME
   ./release-test.R
   ```

6. Allow pop-ups, then sign in with LS Login and UMC Groningen. You will be asked twice.

7. Nothing should fail. Skipped tests are expected.

8. Log in to the UI as admin and remove yourself as a user.

9. In the .env file, clear the password (`ADMIN_PASSWORD=`) and save.

### CICD 
- Note CICD only runs test as admin as we cannot connect to an OIDC account.
- Using `armadillo.get_credentials` will run locally but fail at CICD.
