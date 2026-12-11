# dockpost-site

The web presence of [Dockpost](https://github.com/KandlerLi/dockpost), the open-source,
add-on based mail client: the `dockpost.org` domain, and later its website.

The app, its add-on SDK and their documentation live in the Dockpost repository; this one
holds what is served under `dockpost.org`.

Decisions about the domain, the website and its hosting are ADRs in the Dockpost
repository's [`docs/decisions/`](https://github.com/KandlerLi/dockpost/tree/main/docs/decisions).

## What is here

- `main.tf`: the Route 53 hosted zone for `dockpost.org`. Route 53 created it when it
  registered the domain, so Terraform imports it. `prevent_destroy` guards it, because the
  registration delegates to this zone's name servers.

## Deploying

Changes go through a pull request. `checks.yml` validates and plans on the PR, and
`apply.yml` applies after the merge to `main`. Both use the reusable workflows in
[`KandlerLi/gha-common`](https://github.com/KandlerLi/gha-common) with a deploy role
through GitHub's OIDC, and `security-scan.yml` runs Trivy and Gitleaks.

## Licence

[MPL-2.0](https://www.mozilla.org/MPL/2.0/), like Dockpost.
