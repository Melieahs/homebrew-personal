# mup-personal

Personal package source for [mup](https://github.com/Melieahs/mup) — a lightweight
package manager for native macOS applications.

This is my own source: packages I want to install are added here, one manifest per
package, with artifacts served either from my home LAN CDN
(`http://192.168.1.2:8090/artifacts/`) or from any public https URL.

## Register it

```sh
mup repo add https://raw.githubusercontent.com/Melieahs/mup-personal/main
```

Artifacts on the LAN CDN are served over plain HTTP, which mup refuses by default.
Opt in in `~/.mup/config.json`:

```json
{
  "schemaVersion": 1,
  "install": { "dir": "~/Applications" },
  "repos": [],
  "security": { "allowInsecureHttp": true }
}
```

Only enable this for sources you trust: the manifest itself still comes from this
GitHub repository over HTTPS, and every artifact is verified against its
`sha256` before installation.

## Packages

| id | name | version | format | artifact |
|----|------|---------|--------|----------|
| `chrome-discrete-gpu` | Google Chrome (discrete GPU) | 158.0.8127.108 | zip | LAN CDN |

## Layout

```
index.json                       # source index consumed by `mup repo add`
manifests/<id>.json              # one manifest per package (mup manifest schema v1)
```

The index entry format is `{ schemaVersion, generatedAt, arch, packages[] }` where
each package carries `{ id, name, version, manifest, download.format }`.

## Adding a package

1. Drop the artifact somewhere reachable over https (or the LAN CDN) and compute
   its `sha256`.
2. Add `manifests/<id>.json` following the manifest schema (`schemaVersion: 1`).
3. Add the matching entry to `index.json` (keep ids sorted).
4. Commit and push; `mup update` on the client picks up the new index.
