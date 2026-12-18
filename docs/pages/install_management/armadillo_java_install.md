# Armadillo Java Quicksetup

For trying Armadillo or testing packages on your own computer (Mac, Linux or Windows).

!!! note
    This setup is for local testing only, not for production. It uses the built-in admin login and has no authentication server. For production, install Armadillo via [systemd](armadillo_install.md).

Unlike the [Docker quickstart](armadillo_docker_install.md), Armadillo here manages its own analysis containers, so you can add, start and stop profiles in the user interface.

## Requirements

- Java 21
    - Mac: `brew install --cask temurin@21`
    - Linux (Ubuntu): `sudo apt install openjdk-21-jre-headless`
    - Windows: install Java 21 from [Adoptium](https://adoptium.net/)
- Docker, running ([Docker Desktop](https://docs.docker.com/desktop/) on Mac and Windows)

## On a Mac

Check these [Docker Desktop settings](https://docs.docker.com/desktop/settings-and-maintenance/settings/):

- **Advanced**: tick *Allow the default Docker socket to be used*. Armadillo starts profiles through `/var/run/docker.sock`, which this setting creates.
- **General** (Apple silicon only): tick *Use Rosetta for x86_64/amd64 emulation on Apple Silicon*. Some profile images are only built for Intel and run more slowly under emulation. `datashield/rock-base` has an Apple silicon build.
- **Resources**: set the memory limit to at least 8 GB. Each running profile needs its own memory.

## Start Armadillo

In an empty folder, download a [release](https://github.com/molgenis/molgenis-service-armadillo/releases) and the settings template, then start Armadillo from that folder:

```bash
VERSION=5.18.0
curl -fLO https://github.com/molgenis/molgenis-service-armadillo/releases/download/v$VERSION/molgenis-armadillo-$VERSION.jar
curl -fL -o application.yml https://raw.githubusercontent.com/molgenis/molgenis-service-armadillo/master/application.template.yml
mkdir data
java -jar molgenis-armadillo-$VERSION.jar
```

Armadillo reads `application.yml` from the folder it starts in and stores data in the `data` folder there. It does not start if that folder is missing.

Check that it is running:

```bash
curl localhost:8080/actuator/health
```

This should return `{"status":"UP"}`.

## Manage profiles

1. Open [http://localhost:8080](http://localhost:8080) and log in as `admin` with password `admin`.
2. Go to the [Profiles](../basic_usage/armadillo_ui.md#analysis-profiles) page.
3. Add a profile with the add button, or use the `default` profile.
4. Press start. Armadillo pulls the image and runs the container in Docker. The first start takes longer while the image downloads.

## Connect from R

```R
library(DSMolgenisArmadillo)

builder <- DSI::newDSLoginBuilder()
builder$append(
  server = "armadillo",
  url = "http://localhost:8080",
  user = "admin",
  password = "admin",
  driver = "ArmadilloDriver",
  profile = "default"
)
conns <- DSI::datashield.login(logins = builder$build())
```

## Stop Armadillo

Press `Ctrl-C` in the terminal where Armadillo runs. Profile containers keep running: stop them on the Profiles page before stopping Armadillo, or in Docker.
