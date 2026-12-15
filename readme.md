<div align="center">

[<img src="misc/tokay.svg" width="400"/>]()
</div>

## Hiya!

**Tokay** is a [boot**c**](https://bootc.dev) Linux distro focusing on stability and reliability with sensibly configured, [sandboxed](https://flatpak.org/) applications, as well as some accessibility tweaks.

<br>

## Interface

![Picture of two screenshots that slightly overlap each other. The top-left image shows the desktop with the LibreWolf browser and Foliate e-book reader in split-screen. The bottom-right image shows the lock screen with a solid blue background.](misc/screenshots.png)

**Tokay** uses the [niri](https://github.com/niri-wm/niri) scrolling window manager with the [noctalia](https://noctalia.dev/shell) shell, configured to be as space- and resource-efficient as possible. Unnecessary borders, rounded corners and flashy animations are removed and in lieu of square windows, a compact sidebar, and a desktop that runs on four gigabytes of memory.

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

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **Tokay** from any existing [boot**c**](https://bootc.dev)/[RPM-OSTree](https://coreos.github.io/rpm-ostree) system. Your data in `/home`, including Flatpak apps, persist across deployments.

`bootc switch --apply ghcr.io/calamityfox/tokay:latest`

> The first rebase is not verified since my Cosign key isn't installed yet, but all future upgrades are automatically verified against [`/usr/share/tokay/cosign.pub`](root/usr/share/tokay/cosign.pub)

<br>

### Fallback: rebasing with OSTree

If you with to be able to [pin your current deployment](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#pinning-and-cleaning-deployments), or want to [layer packages](https://docs.fedoraproject.org/en-US/iot/adding-layered), you can rebase with RPM-OSTree directly. However, it's possible that [boot**c** will replace OSTree entirely](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3) at some point.
```
sudo ostree admin pin 0
rpm-ostree rebase --reboot ostree-unverified-registry:ghcr.io/calamityfox/tokay:latest

# Optional: rebase again to signed image after booting from unsigned:
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/calamityfox/tokay:latest
```
> Unlike with boot**c**, OSTree doesn't automatically follow [`/etc/containers/policy.json`](root/etc/containers/policy.json) so you have to manually rebase to the signed image, after which all updates are verified.

<br>

### ISO builds

Full ISO builds will come at some point, but I'm focusing on making **Tokay** actually work. Follow [#6](https://github.com/CalamityFox/Tokay/issues/6) for updates.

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

