# BookStack for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/bookstack-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/bookstack-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/bookstack-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/bookstack-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/bookstack-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/bookstack-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/bookstack-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18142/badge)](https://www.bestpractices.dev/projects/18142)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fbookstack%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fbookstack%2Fsupply-chain.json)](https://github.com/dgcosenza/bookstack-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fbookstack%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/bookstack-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/bookstack-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/bookstack-docker?label=version&logo=github)](https://github.com/dgcosenza/bookstack-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/bookstack-docker?label=released&logo=github)](https://github.com/dgcosenza/bookstack-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/bookstack-docker?logo=github)](https://github.com/dgcosenza/bookstack-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/bookstack?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/bookstack)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/bookstack/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/bookstack)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/pkgs/container/bookstack)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/bookstack-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/BookStackApp/BookStack/blob/release/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/bookstack-docker?logo=github)](https://github.com/dgcosenza/bookstack-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** Self-hosted wiki and knowledge base platform organized into shelves, books, chapters, and pages with WYSIWYG and Markdown editors for team or personal documentation.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [BookStack](https://www.bookstackapp.com/) - self-hosted documentation and wiki platform powered by PHP 8.4 + Apache. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/bookstack`](https://hub.docker.com/r/dgcosenza/bookstack)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/bookstack`](https://github.com/dgcosenza/bookstack-docker/pkgs/container/bookstack) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/bookstack`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/bookstack-docker`](https://github.com/dgcosenza/bookstack-docker)
- **Upstream Application:** [`BookStackApp/BookStack`](https://www.bookstackapp.com/) (`MIT`)

---

## Overview

`dgcosenza/bookstack` builds official tagged releases of BookStack with Composer production autoloading on Debian 13 + PHP 8.4 Apache for `linux/amd64` and `linux/arm64`:

- **Rootless unprivileged Apache:** Runs as `USER www-data` (`33:33`) on port `8080` under `tini`, verified end-to-end against `dgcosenza/mariadb` with `--cap-drop ALL --security-opt no-new-privileges:true`.
- **Docker Secrets native:** Supports `APP_KEY_FILE` and `DB_PASSWORD_FILE`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| BookStack | `26.12.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 218.8 MB, arm64: 211.3 MB` |
| Last verified build (UTC) | `2026-12-31` |
| Published multi-arch digest | `dgcosenza/bookstack@sha256:ddcf9c2d95e15b71f11bdf6eae09802a964bf2c5eee548672a356e7f9edf5654` |
| GHCR mirror | `ghcr.io/dgcosenza/bookstack@sha256:ddcf9c2d95e15b71f11bdf6eae09802a964bf2c5eee548672a356e7f9edf5654` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/bookstack@sha256:ddcf9c2d95e15b71f11bdf6eae09802a964bf2c5eee548672a356e7f9edf5654` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (87 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2013-7445`, `CVE-2019-19449`, `CVE-2019-19814`, `CVE-2021-3847`, `CVE-2021-3864`, `CVE-2024-21803`, `CVE-2024-58015`, `CVE-2025-69720`, `CVE-2026-0004`, `CVE-2026-113351` (+77 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/bookstack`), **GHCR** (`ghcr.io/dgcosenza/bookstack`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/bookstack`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/bookstack-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `26.12-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `26.12`) | Moving | Latest Debian 13 rebuild of that BookStack release. |
| `26` | Moving | Latest verified BookStack 26.x build. |
| `latest` | Moving | Latest verified BookStack build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/bookstack:26.12@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/bookstack:26.12@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/bookstack:26.12@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | End-to-end smoke-tested with MariaDB (`/status` + `/login` under `--cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | End-to-end smoke-tested with MariaDB (`/status` + `/login` under `--cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

See [`docker-compose.example.yml`](https://github.com/dgcosenza/bookstack-docker/blob/main/docker-compose.example.yml) to launch BookStack with `dgcosenza/mariadb`.

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/bookstack-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | HTTP Web UI | BookStack application & `/status` |
| `/var/www/bookstack/public/uploads` | Owner `www-data:www-data` (`33:33`) | Public image uploads |
| `/var/www/bookstack/storage/uploads` | Owner `www-data:www-data` (`33:33`) | Private file attachments |
| `/var/www/bookstack/themes` | Owner `www-data:www-data` (`33:33`) | Custom themes |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `APP_KEY` / `APP_KEY_FILE` | *(required)* | Laravel encryption key (`base64:...`) |
| `APP_URL` | *(required)* | Public base URL of your BookStack instance |
| `DB_HOST`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD` (`_FILE`) | *(required)* | MariaDB / MySQL connection parameters |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=45s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/status"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/bookstack-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/bookstack:latest

gh attestation verify oci://ghcr.io/dgcosenza/bookstack:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/bookstack-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/bookstack-docker.git
cd bookstack-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/bookstack:local \
  .

./tests/smoke.sh dgcosenza/bookstack:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/bookstack-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (BookStack):** `MIT` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/bookstack-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/BookStackApp/BookStack/blob/release/LICENSE).
