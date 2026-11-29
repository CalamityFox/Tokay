<div align="center">
<img src="misc/logo.svg" width="256"/>
</div>

<br>

**deca** is an immutable Linux distro based on [Fedora's Atomic Desktops](https://docs.fedoraproject.org/en-US/atomic-desktops). It comes with the [`niri`](https://github.com/niri-wm/niri) window manager and [`noctalia`](https://noctalia.dev/shell) shell, with [`cinnamon`](https://github.com/linuxmint/cinnamon) for those who want a more standard desktop.

<br>

The [`run.yml`](.github/workflows/run.yml) workflow pulls [`fedora-bootc:latest`](https://quay.io/fedora/fedora-bootc) and modifies it according to the [`containerfile`](deca/containerfile). Then the image is rechunked with [`chunkah`](https://github.com/coreos/chunkah) and signed with [`cosign`](https://github.com/sigstore/cosign) before being uploaded to [ghcr.io](https://github.blog/news-insights/product-news/introducing-github-container-registry).

<br>

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **deca** from any existing [`rpm-ostree`](https://coreos.github.io/rpm-ostree) or [`bootc`](https://bootc.dev) system:

```
# Pin current deployment
sudo ostree admin pin 0

# Rebase with rpm-ostree:
rpm-ostree rebase ostree-unverified-registry:ghcr.io/calamityfox/deca
```
```
# Pin current deployment
sudo ostree admin pin 0

# Rebase with bootc:
bootc switch --enforce-container-sigpolicy ghcr.io/calamityfox/deca
```
<br>

<div align="center">

[<img src="misc/queer.svg" width="400"/>](https://www.media.mit.edu/publications/your-brain-on-chatgpt)

</div>
