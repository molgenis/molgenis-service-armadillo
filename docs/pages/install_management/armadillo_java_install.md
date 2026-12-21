# Armadillo Java Quicksetup

For trying Armadillo or testing packages on your own computer (Mac or Linux).

!!! note
    This setup is for local testing only. For production, follow the [Armadillo Production Installation](armadillo_install.md) guide.

## Requirements

- Java 21
    - Mac: `brew install --cask temurin@21`
    - Linux (Ubuntu): `sudo apt install openjdk-21-jre-headless`
- Docker, running ([Docker Desktop](https://docs.docker.com/desktop/) on Mac)

## Download

In an empty folder, choose a [release](https://github.com/molgenis/molgenis-service-armadillo/releases) and download it with its settings template:

```bash
VERSION=5.18.0
curl -fLO https://github.com/molgenis/molgenis-service-armadillo/releases/download/v$VERSION/molgenis-armadillo-$VERSION.jar
curl -fL -o application.yml https://raw.githubusercontent.com/molgenis/molgenis-service-armadillo/v$VERSION/application.template.yml
```

## Configuration

Armadillo reads `application.yml` from the folder it starts in and stores data in the `data` folder there. Create that folder, because Armadillo does not start without it:

```bash
mkdir data
```

The template works as it is, with the `admin` / `admin` login on port 8080. To change settings, see the comments in the template, [Authentication server](../basic_usage/auth.md) and [Checking your configuration](armadillo_install.md#checking-your-configuration).

## Start Armadillo

From the same folder:

```bash
java -jar molgenis-armadillo-$VERSION.jar
```

Check that it is running:

```bash
curl localhost:8080/actuator/health
```

This should return `{"status":"UP"}`.

## Next steps

Open [http://localhost:8080](http://localhost:8080) and log in as `admin` / `admin`. To add and start profiles, see [Analysis Profiles](../basic_usage/armadillo_ui.md#analysis-profiles). To connect from R, see the [Researcher step of the Quick Start](../quick_start.md#researcher), using `user = "admin", password = "admin"` in `builder$append()` instead of `token`.

## Stop Armadillo

Press `Ctrl-C` in the terminal where Armadillo runs. Profile containers keep running: stop them on the Profiles page before stopping Armadillo, or in Docker.

If profiles don't start, see the [FAQ](../faq.md).
