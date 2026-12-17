---
title: "Armadillo security checklist"
---

# Security checklist

These checks are for whoever controls the server and its network. Some of them, such as a port scan, can trigger intrusion detection, so only run them on infrastructure you are responsible for or have written permission to test.

- [ ] **The certificate is valid.** Open `https://<server URL>` in a browser and check that there is no certificate warning, that the certificate does not expire soon and that automatic renewal is set up.

- [ ] **HTTP redirects to HTTPS.** The following should return a `301` or `308` with a `location` starting with `https://`:

    ```bash
    curl -I http://<server hostname>
    ```

- [ ] **Only the intended ports are open.** From outside the server's network, only 80 and 443 (and SSH, if you allow it) should be open. In particular, Armadillo itself (8080), the Docker API (2375, 2376) and Rserve (6311) should not be reachable:

    ```bash
    nmap -Pn -p- <server hostname>
    ```

- [ ] **The default admin password has been changed.** Check that you cannot log in to the Armadillo UI with `admin` / `admin`.

- [ ] **If you use a CAS or other restricted environment, the server is only reachable from there.** From a machine outside that environment (no VPN), the following should time out or be refused:

    ```bash
    curl -v --max-time 10 https://<server URL>
    ```
