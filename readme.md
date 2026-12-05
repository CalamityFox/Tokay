<div align="center">

[<img src="misc/logo.svg" width="200"/>]()

**deca** is an immutable Linux distro based on [Fedora](https://fedoraproject.org)'s [Atomic Desktops](https://docs.fedoraproject.org/en-US/atomic-desktops), \
focusing on stability and security, as well as some accessibility tweaks.


It comes with [`niri`](https://github.com/niri-wm/niri), [`noctalia`](https://noctalia.dev/shell) shell, and sensibly configured applications.

<br>

### Container workflow

[`run.yml`](.github/workflows/run.yml) pulls [fedora-bootc:latest](quay.io/fedora/fedora-bootc) builds it with [Buildah](https://buildah.io/) using the `decamake`. \
It's then rechunked with [Chunkah](https://github.com/coreos/chunkah) and pushed to GitHub's [Container Registry](https://github.blog/news-insights/product-news/introducing-github-container-registry), \
and signed with [Cosign](https://github.com/sigstore/cosign) to verify the authenticity of the uploaded image.

<br>

### Preinstalled software

`fedora-bootc` images don't contain any graphical apps, \
so all that are included with **deca** are packaged as [Flatpaks](https://flatpak.org/).

For a list of all preinstalled apps, see the [flatpaks.list](deca/system/usr/share/deca/flatpaks.list).

<br>

### App configuration

MORE TEXT



<br>

### Installation

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **deca** from any [`rpm-ostree`](https://coreos.github.io/rpm-ostree) or [`bootc`](https://bootc.dev) system. \
Apps and data stored in `/home` persists across deployments.

First you should pin your current deployment. \
This ensures that if you run into any issues with **deca**, \
you can [rollback](https://docs.fedoraproject.org/en-US/bootc/manual-rollbacks) to your previous deployment:

`sudo ostree admin pin 0`

<br>

Then either rebase with rpm-ostree:

`rpm-ostree rebase ostree-unverified-registry:ghcr.io/calamityfox/deca`

OR rebase with bootc:

`bootc switch --enforce-container-sigpolicy ghcr.io/calamityfox/deca`

Using ostree is more reliable if you plan to [layer](https://docs.fedoraproject.org/en-US/iot/adding-layered) additional packages.

[Bootc *may* replace rpm-ostree at some point](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3), \
but for now both are functional in their own ways.

### ISO builds

ISO builds will come at some point, \
but I'm focusing on making **deca** actually work. \
Follow [#6](https://github.com/CalamityFox/deca/issues/6) for updates.

<br>

### AI policy

LLMs have led to [mass deforestation](https://www.theguardian.com/environment/ng-interactive/2026/oct/22/finland-google-felling-trees-datacentre), [cognitive debt](https://www.media.mit.edu/publications/your-brain-on-chatgpt), \
and pushed people to [murders and suicides](https://en.wikipedia.org/wiki/Deaths_linked_to_chatbots). 

Regardless of your [opinion](https://arstechnica.com/ai/2026/07/linus-torvalds-to-critics-of-ai-coding-in-linux-fork-it-or-just-walk-away/) on LLMs, \
I don't want them near my project.

If you find a bug or have a suggestion, gladly [share it](https://github.com/CalamityFox/deca/issues/new), \
but please do yourself the grace and write it yourself.

<div align="center">

[<img src="misc/footer.svg" width="300"/>](documentation.md#ai-policy)
</div>

