# Central Analysis Server (CAS)

Relevant for: :material-layers-search:{title="Researchers"}

If you are part of a project which is a collaboration with MOLGENIS, researchers will conduct analysis via a Central Analysis Server (CAS), a web-based RStudio environment. There are two main advantages of using a CAS:

- The correct packages can be pre-installed so that the researcher does not need to set up their environment
- It provides an additional layer of security, as Armadillo can be configured to only accept traffic from the CAS server.

## Accessing our Central Analysis Server

### Requesting access

- Navigate to the [CAS](https://lifecycle.analysis.molgenis.org/)
- Click "Sign in with MOLGENIS" and then the "LS Login" button at the bottom
- Search for your institution and follow its standard login process
- After logging in, you will see an error message saying that login was successful, but that you can't access the server. Email [support@molgenis.org](mailto:support@molgenis.org) to request access.

!!! note
    If your institution does not yet support LS Login, please contact us to find an alternative.

### Using the CAS

- Once we have emailed you to confirm that you have access, follow the link again to the [CAS](https://lifecycle.analysis.molgenis.org/), repeat the login steps from above
- Once logged in, select an analysis profile. [Profiles](../cas.md#analysis-profiles) are collections of DataSHIELD packages that you can use for analysis. Unless you have been instructed otherwise, the default is 'DataSHIELD - Minimal Default'.
- Click next, and you may need to wait a minute whilst a session is spawned.
- Click on the RStudio logo and RStudio will load.
- To learn how to run DataSHIELD analysis, see the [quickstart](../quick_start.md) guide or the comprehensive set of [DataSHIELD Tutorials](https://wiki.datashield.org/en/getting-started/researcher).

### Notes

- This login grants access only to the analysis environment; access to datasets and cohorts must be arranged separately with the cohort.
- No backups are made on the analysis server. Please ensure that your scripts, results, and other outputs are stored elsewhere.
- For information regarding DataSHIELD packages and analysis, see the [DataSHIELD wiki](https://wiki.datashield.org/).
- For other questions and updates about cohorts and the analysis server, contact us at [support@molgenis.org](mailto:support@molgenis.org) or use the DataSHIELD Slack channel (contact us to request access).
- If you are not part of a consortium with us but want to set up your own CAS, see [our CAS infrastructure documentation](../cas.md) for how we set up and operate the CAS at MOLGENIS.
