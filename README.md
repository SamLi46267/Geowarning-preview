# GeoWarning Preview

**[Open the live GeoWarning preview](https://samli46267.github.io/Geowarning-preview/)**

GitHub Pages serves the preview from this repository. It is separate from the production site at geowarning.cn. Updates to `site/` on `main` deploy automatically.

## Preview in Codespaces

Open **Code → Codespaces → Create codespace on main**. In the **Ports** tab, use the globe icon beside port **8000** to open the website. The port should read **Private**, which limits access to the signed-in codespace creator.

On startup, the codespace pulls the latest preview commit. For a codespace that is already running, run `git pull --ff-only` in its terminal and reload the website. Changes are pushed to this preview after a build is tested. `SOURCE_COMMIT` records the corresponding GeoWarning revision.

This repository holds a static build and the collected data packaged with that build. It includes no production workflow, custom domain, or provider credential. The preview copy has visitor analytics disabled, and alert pages may label older packaged data as stale. Codespaces uses your account's included usage or billing settings.

## Refresh the preview from the GeoWarning checkout

Run `tools/import-build.sh /path/to/ndw <tested-commit>` in this repository. The source checkout should be at that tested revision so its build script matches. Review the staged static build and commit it to this preview repository’s `main` branch. Publish production through the separate GeoWarning release workflow only with approval.
