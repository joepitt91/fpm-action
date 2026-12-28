# Effing Package Management (FPM) Action

Build package using fpm.

**NOTE:** Do NOT pass `--package` - this is hard coded in the action to ensure the target folder
exists and the package file can be detected.

## Inputs

* **args** (required): The command line arguments to run fpm with.

## Outputs

* **package-path**: The path to the generated package file.

## Usage

```yaml
name: Build
on:
  push:
    tags:
      - "v**"
permissions:
  packages: write
jobs:
  build:
    name: Build package
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Build Package
        id: build
        uses: joepitt91/fpm-action@v1
        with:
          args: >
            --after-install .packaging/post-install.sh
            --after-remove .packaging/post-remove.sh
            --architecture all
            --before-remove .packaging/pre-remove.sh
            --chdir rootfs
            --deb-config .packaging/debconf.sh
            --deb-systemd systemd/my-app.service
            --deb-systemd-auto-start
            --deb-systemd-enable
            --deb-systemd-restart-after-upgrade
            --deb-templates .packaging/debconf.template
            --depends caddy
            --description "My awesome app."
            --directories /etc/my-app
            --directories /usr/share/my-app
            --force
            --input-type dir
            --iteration 1
            --license "GPL-3.0-or-later"
            --maintainer "My Name <me@domain.tld>"
            --name my-app
            --output-type deb
            --url "https://github.com/my-org/my-app"
            --vendor "My Org"
            --version "${{ github.ref_name }}"
            .

      - name: Upload package
        uses: actions/upload-artifact@v4
        with:
          name: debian-package
          path: ${{ steps.fpm.outputs.package-path }}
          if-no-files-found: error
```
