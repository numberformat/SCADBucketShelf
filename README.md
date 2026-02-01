# Lowes and Home Depot 5 Gallon Bucket Shelf

👉 Interactive viewer: https://numberformat.github.io/SCADBucketShelf/

This is a bucket shelf to be used to store standard 5 gallon buckets. It works with both Lowes (blue) and Home depot (orange) buckets.

## Features and Uses

- Includes a shelf on the top level used to hold anything you want.
- Put on caster wheels to roll it around your shop.
- Use these buckets to store my tools or sort items

Use this design to get measurements (cut-list) for your lumber and can be used to illustrate how the parts assemble together. Use standard deck screws and an impact driver to assemble.

The wood used to build this is standard 1x2, 1x4 and 2x4 lumber.

The design of this shelf can be customized to hold as many buckets you have room for. Just open the scad file and customize it to your requirements.

The bucket pictured is included, it can be used as a placeholder. Just un-comment in the code to render it.

If you improve on this design all I ask is if you would publish it as a remix to this project.

---

## What this repo contains

- `src/models/` — OpenSCAD source files (top-level only)
- `src/assets/` — Pre-built assets (top-level only)
- `src/images/` — Optional user images (any format, converted to PNG)
- `site/` — Generated viewer output (build artifact)

---

## Build

**macOS / Linux (bash):**
```bash
./pipeline.sh build
```

**Windows (PowerShell 7+):**
```powershell
.\pipeline.ps1 build
```

---

## Viewer

Run the local viewer:

```bash
./pipeline.sh run
```

```powershell
.\pipeline.ps1 run
```

## Upload to Github and enable Pages

Enable GitHub Pages to publish the viewer:

Optional (guided, console-only auth supported):

```bash
./pipeline.sh create-github
```

```powershell
.\pipeline.ps1 create-github
```

The setup will initialize a git repo if needed, commit your current files, and ask how to handle any existing `origin` remote.

If GitHub Actions is disabled in the new repo, enable it here:

```
https://github.com/<owner>/<repo>/settings/actions
```

After GitHub Actions publishes the `gh-pages` branch, enable Pages here:

```
https://github.com/<owner>/<repo>/settings/pages
```

Token scope guidance (classic PAT):
- public repos only: `public_repo`
- private repos: `repo`
- org repos: `admin:org`
Avoid `delete_repo` and `project` unless you explicitly need them.

Optional (guided):

```bash
./pipeline.sh create-github
```

```powershell
.\pipeline.ps1 create-github
```

1. Go to **Settings** → **Pages**
2. **Source**: Deploy from a Branch
3. Select `gh-pages` and `/ (root)`
4. Save and wait for the site to publish

The viewer includes:
- Image browser with thumbnails and 3D toggle (for STL previews)
- README and LICENSE tabs (rendered into the page during build)
- Build date shown under the page title

---

## Releases

Each build on `main` publishes STL assets as a GitHub Release.

---

## Pipeline

This project uses the SCADPipeline build system. See the pipeline README for details and updates: [SCADPipeline README](https://github.com/numberformat/SCADPipeline).
