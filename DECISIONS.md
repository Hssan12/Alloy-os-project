# DECISIONS.md

- 2026-12-09: Keep the existing repository and implement on `p1-base-image`; do not overwrite `main` until P1 passes validation.
- 2026-12-09: Target Fedora 42 as the initial product base. Package availability and exact package names must be verified during P1.
- 2026-12-09: Use a bootc-oriented OCI image as the primary deliverable, with rpm-ostree compatibility retained where supported.
- 2026-12-09: Use KDE Plasma 6 on Wayland.
- 2026-12-09: Keep SELinux enforcing and use policy modules rather than disabling it.
- 2026-12-09: Shipping proprietary drivers, proprietary codecs, Google Play Services, Microsoft binaries, and DRM bypass tools is prohibited.
