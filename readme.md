[<img src="misc/readme-logo.svg" width="420"/>]()
## Hiya!

**deca** is an immutable Linux distro based on [Fedora's Atomic Desktops](https://docs.fedoraproject.org/en-US/atomic-desktops), \
focusing on stability and security, as well as some accessibility tweaks.


It comes with [niri-wm](https://github.com/niri-wm/niri), [noctalia-shell](https://noctalia.dev/shell), and sensibly configured applications.

<br>

## Container workflow

[`run.yml`](.github/workflows/run.yml) pulls [fedora-bootc](quay.io/fedora/fedora-bootc) and builds it with [Buildah](https://buildah.io/) using the `decamake`. \
It's then rechunked with [Chunkah](https://github.com/coreos/chunkah) and pushed to GitHub's [Container Registry](https://github.blog/news-insights/product-news/introducing-github-container-registry), \
and signed with my [Cosign](https://github.com/sigstore/cosign) [`public key`](misc/cosign.pub) to verify the authenticity of the uploaded image.

<br>

## Preinstalled software

Fedora-bootc images don't contain any graphical apps, \
so all that are included with **deca** are packaged as [Flatpaks](https://flatpak.org/).

For a list of all preinstalled apps, see the [`flatpaks.list`](deca/system/usr/share/deca/flatpaks.list).

<br>

## App configuration

MORE TEXT

<br>

## Installation

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **deca** from any [rpm-ostree](https://coreos.github.io/rpm-ostree) or [bootc](https://bootc.dev) system. \
Apps and data stored in `/home` persists across deployments.

You should also [pin your current OSTree deployment](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#pinning-and-cleaning-deployments). \
This ensures that if you run into any issues with **deca**, \
you can just [roll back](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rolling-back) to your previous deployment:

`sudo ostree admin pin 0`

> [!NOTE]
> Deployment pinning doesn't work on bootc-only systems

<br>

Then either rebase with rpm-ostree, or with bootc.
> Rebasing with rpm-ostree is required to [layer](https://docs.fedoraproject.org/en-US/iot/adding-layered) packages, \
> though [bootc *may* replace rpm-ostree](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3) in Fedora images someday:

<br>

`rpm-ostree rebase ostree-unverified-registry:ghcr.io/calamityfox/deca`

`bootc switch --enforce-container-sigpolicy ghcr.io/calamityfox/deca`

<br>

## ISO builds

ISO builds will come at some point, \
but I'm focusing on making **deca** actually work. \
Follow [#6](https://github.com/CalamityFox/deca/issues/6) for updates.

<br>

## Bug reporting

If you find any bugs or issues in **deca**, please [report them!](https://github.com/CalamityFox/deca/issues) \
For urgent security disclosures you can also send me an email, \
and optionally encrypt your message with my [age](https://github.com/FiloSottile/age) [`public key`](misc/age.pub):

*calamityfox [at] purelymail [dot] com*

<br>

## Development

**deca**'s development happens at [**deca-testing**](https://github.com/CalamityFox/deca-testing). \
When **deca-testing** reaches a stable point, \
it's changes are pushed to the main repo.

<br>

## AI policy

LLMs have led to [mass deforestation](https://www.theguardian.com/environment/ng-interactive/2026/oct/22/finland-google-felling-trees-datacentre), [cognitive debt](https://www.media.mit.edu/publications/your-brain-on-chatgpt), \
and pushed people to commit [murders and suicides](https://en.wikipedia.org/wiki/Deaths_linked_to_chatbots). 

Regardless of your [opinion](https://arstechnica.com/ai/2026/07/linus-torvalds-to-critics-of-ai-coding-in-linux-fork-it-or-just-walk-away/) on LLMs, \
I don't want them near my project.

<br>

[<img src="misc/readme-footer.svg" width="300"/>](documentation.md#ai-policy)
</div>

