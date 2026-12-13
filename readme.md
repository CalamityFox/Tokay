<div align="center">

[<img src="misc/tokay.svg" width="520"/>]()
</div>

## Hiya!

**Tokay** is an immutable Linux distro based on [Fedora's Atomic Desktops](https://docs.fedoraproject.org/en-US/atomic-desktops), focusing on stability and security with sensibly configured, [sandboxed](https://flatpak.org/) applications, as well as some accessibility tweaks.

<br>

## Interface

![Screenshot showing the LibreWolf browser and Foliate e-book reader in split-screen](misc/image.png)

**Tokay** uses the [Niri](https://github.com/niri-wm/niri) window manager with the [Noctalia](https://noctalia.dev/shell) shell, configured to be as space- and resource-efficient as possible. Unnecessary borders, rounded corners and flashy animations are removed and in lieu of a square windows, a compact sidebar, and a desktop that runs on a computer with four gigabytes of memory.

<br>

### App configuration

TYPE STUFF HERE SOON

Fedora-bootc images don't contain any graphical apps, so all that are included with **Tokay** are packaged as [Flatpaks](https://flatpak.org/).

See the `FLATPAKS` array in the [`run.yml`](.github/workflows/run.yml).

<br>

### Accessibility

TYPE STUFF HERE

<br>

## Installation

### Rebasing

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **Tokay** from any existing [`rpm-ostree`](https://coreos.github.io/rpm-ostree) system. Apps and data stored in `/home` persist across deployments. You can [pin your current deployment](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#pinning-and-cleaning-deployments), to ensure you have a working state to [rollback](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rolling-back) to.

```
sudo ostree admin pin 0
rpm-ostree rebase --reboot ostree-unverified-registry:ghcr.io/calamityfox/tokay:latest
```

<br>

***Experimental: Rebasing with [`bootc`](https://bootc.dev):***

It's possible that [`bootc` will replace `rpm-ostree`](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3) at some point. You can rebase from a BOOTC system directly:

`bootc switch --apply --enforce-container-sigpolicy ghcr.io/calamityfox/tokay:latest`

> `bootc` doesn't currently support [layering packages](https://docs.fedoraproject.org/en-US/iot/adding-layered), nor [deployment pinning](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#pinning-and-cleaning-deployments)

<br>

### ISO builds

ISO builds will come at some point, but I'm focusing on making **Tokay** actually work. Follow [#6](https://github.com/CalamityFox/Tokay/issues/6) for updates.

<br>


## Development

### Bug reporting

If you find any bugs or issues in **Tokay**, please [report them!](https://github.com/CalamityFox/Tokay/issues) For urgent security disclosures you can also send me an email, and encrypt your message with my [age](https://github.com/FiloSottile/age) [`public key`](misc/age.pub):

*calamityfox [at] purelymail [dot] com*

<br>

### [`run.yml`](.github/workflows/run.yml) workflow

**Tokay** pulls [fedora-bootc:latest](quay.io/fedora/fedora-bootc) and builds it with [Buildah](https://buildah.io/) using the `tokaymake`. It's then rechunked with [Chunkah](https://github.com/coreos/chunkah) and pushed to GitHub's [Container Registry](https://github.blog/news-insights/product-news/introducing-github-container-registry), and signed with my [Cosign](https://github.com/sigstore/cosign) [`public key`](misc/cosign.pub) to verify the authenticity of the uploaded image.

<br>

### [`tag.yml`](.github/workflows/tag.yml) workflow

Changes to **Tokay** are pushed to `tokay:unstable`, where I test them to ensure nothing is broken. If a commit is stable, I promote it to `tokay:latest` and users can update to it.

<br>

### AI policy

LLMs have led to [mass deforestation](https://www.theguardian.com/environment/ng-interactive/2026/oct/22/finland-google-felling-trees-datacentre), [cognitive debt](https://www.media.mit.edu/publications/your-brain-on-chatgpt), and pushed people to commit [murders and suicides](https://en.wikipedia.org/wiki/Deaths_linked_to_chatbots). 

Regardless of your [opinion](https://arstechnica.com/ai/2026/07/linus-torvalds-to-critics-of-ai-coding-in-linux-fork-it-or-just-walk-away/) on LLMs, I don't want them near my project.

<br>

<div align="center">

[<img src="misc/footer.svg" width="350"/>](documentation.md#ai-policy)
</div>

