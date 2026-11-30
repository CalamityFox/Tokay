### Container workflow

[`run.yml`](.github/workflows/run.yml) pulls [fedora-bootc:latest](quay.io/fedora/fedora-bootc) builds it with [Buildah](https://buildah.io/) using the [`containerfile`](deca/containerfile). \
The created image is rechunked with [Chunkah](https://github.com/coreos/chunkah) pushed to GitHub's [Container Registry](https://github.blog/news-insights/product-news/introducing-github-container-registry). \
[Cosign](https://github.com/sigstore/cosign) is used to verify the authenticity and integrity of the uploaded container.
<br>
<br>

### Preinstalled software

`fedora-bootc` images don't contain any graphical apps, \
so all that are included with **deca** are packaged as [Flatpaks](https://flatpak.org/).

For a list of all preinstalled apps, see the [flatpaks.list](deca/system/usr/share/deca/flatpaks.list).
<br>
<br>

### App configuration

MORE TEXT
