---
title: "Testing an Armadillo deployment"
---
# Testing a deployment

This page checks a new Armadillo deployment. It tests:

- **Server setup:** the service is running.
- **User interface:** admin access, profiles and data upload.
- **Connection and researcher testing:** the server is reachable and a researcher can analyse data.

In the commands, replace `<server URL>` with the address of your Armadillo server (for example `https://armadillo.example.org`).

There are two ways to deploy Armadillo for researchers. In a **CAS deployment**, researchers analyse data in a web-based RStudio on a Central Analysis Server, and Armadillo only accepts traffic from it. In a **non-CAS deployment**, researchers use their own R and RStudio. We recommend a CAS deployment; see [Central Analysis Server](../basic_usage/central_analysis_server.md) for more information. Where the steps differ, choose the tab for your deployment.

## 1. Server setup

Connect to the server running Armadillo and run these commands in a terminal:

1. [ ] Check that the service is running. This should print `active`:
    {: data-check="service" }

    ```bash
    systemctl is-active armadillo
    ```

    If this fails, see [Armadillo is not running](#armadillo-is-not-running).

2. [ ] Check that Armadillo answers locally. This should print `HTTP/1.1 200`:
    {: data-check="local" }

    ```bash
    curl -sSI http://localhost:8080 | head -1
    ```

    If this fails, see [Armadillo is not running](#armadillo-is-not-running).

3. [ ] Check that the server can reach its authentication server. Set `OIDC_URL` to the `--oidc_url` value you used when installing. This should print JSON starting `{"issuer":"` followed by your `OIDC_URL`:
    {: data-check="auth" }

    ```bash
    export OIDC_URL=<oidc url>
    curl -sS "$OIDC_URL/.well-known/openid-configuration" | head -c 200; echo
    ```

    If this fails, see [The authentication server is not reachable](#the-authentication-server-is-not-reachable).

## 2. User interface

1. Go to `<server URL>` in the browser.

2. [ ] Check that the default admin password does not work. Try to log in with username `admin` and password `admin`. The login should be rejected.
    {: data-check="adminpw" }

    If the login works, see [Changing the default admin password](#changing-the-default-admin-password).

3. [ ] Test both logins:
    {: data-check="logins" }

    1. Log in with the admin username and password, and check that you can see the projects and users pages.
    2. On the users page, add your own institutional email address as a user with the **admin** option ticked.
    3. Log out, log back in using institutional login with that email address, and check that you can see the projects and users pages.

4. [ ] On the profiles page, check that the `default` profile is running. If it is stopped, start it with the start button and wait for it to finish loading.
    {: data-check="profile-ui" }

5. Download the test data, [mtcars.csv](https://raw.githubusercontent.com/molgenis/molgenis-service-armadillo/master/scripts/release/external/mtcars.csv) (right-click the link and choose "Save link as").

6. On the projects page, create a project named `deployment-test` and give your institutional email address access to it.

7. Click on `deployment-test`, add a folder named `data`, and click on it.

8. [ ] In the `data` folder, click on "Select a file to upload" and select the `mtcars.csv` you have just downloaded. Click upload. Then click on the uploaded `mtcars` table and check that the preview shows 10 rows and 11 columns.
    {: data-check="upload" }

## 3. Connection and researcher testing

=== "CAS deployment"

    ### Setup

    [Log in to the CAS](../basic_usage/central_analysis_server.md#using-the-cas), select 'minimal default' and click on the RStudio icon. The packages are already installed.

    ### Connection testing

    In RStudio, open a terminal (**Tools > Terminal > New Terminal**).

    Set the server URL once, replacing the example with yours (no spaces around `=`, no trailing slash), and derive the hostname from it:

    ```bash
    export ARMADILLO_URL=https://armadillo.example.org
    export ARMADILLO_HOST=$(echo "$ARMADILLO_URL" | sed 's|^[a-z]*://||; s|/.*||')
    ```

    Then run these:

    1. [ ] Check that https works with a valid certificate. This should return headers with no certificate error:
        {: data-check="https" }

        ```bash
        curl -sSI "https://$ARMADILLO_HOST"
        ```

        If this fails, see [SSL certificate error in R](#ssl-certificate-error-in-r).

    2. [ ] A CAS deployment should only allow the CAS's IP address to reach the Armadillo server. Contact us at [support@molgenis.org](mailto:support@molgenis.org) for the CAS IP address and add it to the server's firewall allow list. Then check that the server cannot be reached from outside the CAS. **On your local laptop** (no VPN), run the following. It should time out or be refused, unless you have deliberately left the admin web interface open:
        {: data-check="cas-ip" }

        ```bash
        export ARMADILLO_URL=https://armadillo.example.org
        curl -v --max-time 10 "$ARMADILLO_URL"
        ```

    ### Researcher testing

    1. [ ] Click again on the CAS tab in your browser. Create a new script (**File > New File > R Script**), paste in the following, select it and press Ctrl+Enter (Cmd+Enter on a Mac) to load the packages and fetch a token:
        {: data-check="token" }

        ```r
        library(DSI)
        library(DSMolgenisArmadillo)
        library(dsBaseClient)

        url <- "<server URL>"
        token <- armadillo.get_credentials(url)
        ```

        This opens a web browser:

        1. Click "Sign in with LS Login".
        2. Search for your institution and follow its standard login process, using the same email address that was added as a user in the Armadillo UI. If your institution does not yet support LS Login, contact us at [support@molgenis.org](mailto:support@molgenis.org) to find an alternative.

        Back in RStudio, check the token. This should show `Formal class 'ArmadilloCredentials'` with 7 slots, including `access_token`:

        ```r
        str(token)
        ```

        If this fails, see [Fetching the token fails](#fetching-the-token-fails).

    2. [ ] Use the token to log in to the server. This should finish without an error:
        {: data-check="login" }

        ```r
        builder <- newDSLoginBuilder()
        builder$append(
          server = "armadillo",
          url = url,
          token = token@access_token,
          driver = "ArmadilloDriver",
          profile = "default"
        )
        conns <- datashield.login(builder$build())
        ```

        If this fails, see [The profile is not running](#the-profile-is-not-running).

    3. [ ] Check the available profiles. The list should include `default`:
        {: data-check="profiles" }

        ```r
        datashield.profiles(conns)
        ```

    4. [ ] Check the available tables. The list should include `deployment-test/data/mtcars`:
        {: data-check="tables" }

        ```r
        datashield.tables(conns)
        ```

        If the table is missing, see [The researcher cannot assign the table](#the-researcher-cannot-assign-the-table).

    5. [ ] Assign the table and get its column names. The assignment should succeed and the column names should be `mpg cyl disp hp drat wt qsec vs am gear carb`:
        {: data-check="assign" }

        ```r
        datashield.assign.table(conns, "mtcars", "deployment-test/data/mtcars")
        ds.colnames("mtcars", datasources = conns)
        ```

    6. Log out:

        ```r
        datashield.logout(conns)
        ```

=== "Non-CAS deployment"

    ### Setup

    You need network access to the server you are testing.

    1. Download and install R from [CRAN](https://cran.r-project.org/) for your operating system.
    2. Download and install RStudio Desktop from [Posit](https://posit.co/download/rstudio-desktop/).
    3. Open RStudio.
    4. In the R **Console**, install and load the packages needed for researcher testing:

        ```r
        install.packages(c("DSI", "DSMolgenisArmadillo", "MolgenisArmadillo", "dsBaseClient"))

        library(DSI)
        library(DSMolgenisArmadillo)
        library(MolgenisArmadillo)
        library(dsBaseClient)
        ```

    ### Connection testing

    In a terminal on any machine outside the server's network.

    Set the server URL once, replacing the example with yours (no spaces around `=`, no trailing slash), and derive the hostname from it:

    ```bash
    export ARMADILLO_URL=https://armadillo.example.org
    export ARMADILLO_HOST=$(echo "$ARMADILLO_URL" | sed 's|^[a-z]*://||; s|/.*||')
    ```

    Then run these:

    1. [ ] Check that https works with a valid certificate. This should return headers with no certificate error:
        {: data-check="https" }

        ```bash
        curl -sSI "https://$ARMADILLO_HOST"
        ```

        If this fails, see [SSL certificate error in R](#ssl-certificate-error-in-r).

    ### Researcher testing

    1. [ ] In RStudio, create a new script (**File > New File > R Script**), paste in the following, select it and press Ctrl+Enter (Cmd+Enter on a Mac) to load the packages and fetch a token:
        {: data-check="token" }

        ```r
        library(DSI)
        library(DSMolgenisArmadillo)
        library(dsBaseClient)

        url <- "<server URL>"
        token <- armadillo.get_credentials(url)
        ```

        This opens a web browser:

        1. Click "Sign in with LS Login".
        2. Search for your institution and follow its standard login process, using the same email address that was added as a user in the Armadillo UI. If your institution does not yet support LS Login, contact us at [support@molgenis.org](mailto:support@molgenis.org) to find an alternative.

        Back in RStudio, check the token. This should show `Formal class 'ArmadilloCredentials'` with 7 slots, including `access_token`:

        ```r
        str(token)
        ```

        If this fails, see [Fetching the token fails](#fetching-the-token-fails).

    2. [ ] Use the token to log in to the server. This should finish without an error:
        {: data-check="login" }

        ```r
        builder <- newDSLoginBuilder()
        builder$append(
          server = "armadillo",
          url = url,
          token = token@access_token,
          driver = "ArmadilloDriver",
          profile = "default"
        )
        conns <- datashield.login(builder$build())
        ```

        If this fails, see [The profile is not running](#the-profile-is-not-running).

    3. [ ] Check the available profiles. The list should include `default`:
        {: data-check="profiles" }

        ```r
        datashield.profiles(conns)
        ```

    4. [ ] Check the available tables. The list should include `deployment-test/data/mtcars`:
        {: data-check="tables" }

        ```r
        datashield.tables(conns)
        ```

        If the table is missing, see [The researcher cannot assign the table](#the-researcher-cannot-assign-the-table).

    5. [ ] Assign the table and get its column names. The assignment should succeed and the column names should be `mpg cyl disp hp drat wt qsec vs am gear carb`:
        {: data-check="assign" }

        ```r
        datashield.assign.table(conns, "mtcars", "deployment-test/data/mtcars")
        ds.colnames("mtcars", datasources = conns)
        ```

    6. Log out:

        ```r
        datashield.logout(conns)
        ```

## 4. Clean up

In the Armadillo UI, delete the `deployment-test` project.

## Checklist

- [ ] The service is running
    {: data-check="service" }
- [ ] Armadillo answers locally
    {: data-check="local" }
- [ ] The server can reach its authentication server
    {: data-check="auth" }
- [ ] The default admin password is rejected
    {: data-check="adminpw" }
- [ ] Admin and institutional logins work
    {: data-check="logins" }
- [ ] The `default` profile is running
    {: data-check="profile-ui" }
- [ ] A data file can be uploaded
    {: data-check="upload" }
- [ ] https has a valid certificate
    {: data-check="https" }
- [ ] The server cannot be reached from outside the CAS (CAS deployment only)
    {: data-check="cas-ip" }
- [ ] A researcher can sign in with their institution and fetch a token
    {: data-check="token" }
- [ ] A researcher can log in to the server
    {: data-check="login" }
- [ ] The `default` profile is listed
    {: data-check="profiles" }
- [ ] The table is listed
    {: data-check="tables" }
- [ ] The table can be assigned and its column names are correct
    {: data-check="assign" }

## Common problems

### Armadillo is not running

`systemctl is-active armadillo` does not print `active`, or Armadillo does not answer on `localhost:8080`. Start it with `sudo systemctl start armadillo`. If it stops again, read the latest log in `/var/log/armadillo/`. If the log says `The configuration contains keys Armadillo does not recognise`, fix or remove the listed keys in `/etc/armadillo/application.yml`.

### The authentication server is not reachable

The server cannot fetch the OIDC configuration. Check that `OIDC_URL` is the `--oidc_url` value you used when installing, and that the server's firewall or proxy allows outbound access to your authentication server.

### Changing the default admin password

Change the admin password. On the server, edit `/etc/armadillo/application.yml` and set a strong password under `spring.security.user.password`:

```yaml
spring:
  security:
    user:
      password: <a strong password>
```

Then restart Armadillo and check that it is running again. The second command should print `active`:

```bash
sudo systemctl restart armadillo
systemctl is-active armadillo
```

Reload the page and try `admin`/`admin` again. The login should now be rejected.

### SSL certificate error in R

The error is `SSL peer certificate ... unable to get local issuer certificate (20)`. The login works in the browser but fails in R. The server certificate is missing its intermediate certificates: nginx's `ssl_certificate` points at the leaf certificate only. Browsers fetch the missing intermediates themselves, but R's curl does not. Point `ssl_certificate` at the full-chain file and reload nginx.

### Fetching the token fails

No browser window opens, or the sign-in does not complete. Allow pop-ups in your browser and run the command again, and check that `url` is the full address of your server, starting with `https://`.

The token depends on the server's authentication settings. Check that this shows your issuer URL and client ID under `auth`:

```bash
curl -sS "<server URL>/actuator/info"
```

If `auth` is missing or wrong, check the settings in either of these ways, then restart Armadillo if you changed anything in the file:

- **In the UI:** on the System page, in the Authentication server card, check that "Device client URI" is your issuer URL and "Device client ID" is your client ID. Click the pencil icon to edit them.
- **In the file:** in `/etc/armadillo/application.yml`, check `issuer-uri` under `spring.security.oauth2.resourceserver.jwt` and `client-id` under `spring.security.oauth2.resourceserver.opaquetoken`.

The client in your authentication server must also allow the device authorization grant.

### The profile is not running

Logging in to the server fails, or `datashield.profiles(conns)` does not list `default`. The `default` profile has not been started. An administrator can start it on the profiles page of the Armadillo UI (step 4 of "User interface" above) and wait for it to finish loading, then the researcher can log in again.

### The researcher cannot assign the table

Assigning `deployment-test/data/mtcars` fails, or the table is missing from `datashield.tables(conns)`. Your email address has not been given access to the `deployment-test` project. Check step 6 of "User interface" above, and that you signed in with the same email address.
