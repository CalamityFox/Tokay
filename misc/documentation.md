### Container workflow

[`run.yml`](.github/workflows/run.yml) pulls [fedora-bootc:latest](quay.io/fedora/fedora-bootc) builds it with [Buildah](https://buildah.io/) using the `decaconf`. \
The created image is rechunked with [Chunkah](https://github.com/coreos/chunkah) pushed to GitHub's [Container Registry](https://github.blog/news-insights/product-news/introducing-github-container-registry). \
[Cosign](https://github.com/sigstore/cosign) is used to verify the authenticity and integrity of the uploaded container.

<br>

### Preinstalled software

`fedora-bootc` images don't contain any graphical apps, \
so all that are included with **deca** are packaged as [Flatpaks](https://flatpak.org/).

For a list of all preinstalled apps, see the [flatpaks.list](deca/system/usr/share/deca/flatpaks.list).

<br>

### App configuration

MORE TEXT

<br>

### ISO builds

ISO builds will come at some point, but I'm focusing on making **deca** actually work first. \
Follow [#6](https://github.com/CalamityFox/deca/issues/6) for updates.

## Installation

### Rebasing

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **deca** from any existing [`rpm-ostree`](https://coreos.github.io/rpm-ostree) or [`bootc`](https://bootc.dev) system. \
Apps and data stored in `/home` persists across deployments.

First you should pin your current deployment. \
This ensures that if you run into any issues with **deca**, \
you can [rollback](https://docs.fedoraproject.org/en-US/bootc/manual-rollbacks) to your previous deployment:

`sudo ostree admin pin 0`

Then either rebase with rpm-ostree:

`rpm-ostree rebase ostree-unverified-registry:ghcr.io/calamityfox/deca`

OR rebase with bootc:

`bootc switch --enforce-container-sigpolicy ghcr.io/calamityfox/deca`

Using ostree is more reliable if you plan to [layer](https://docs.fedoraproject.org/en-US/iot/adding-layered) additional packages.

[Bootc *may* replace rpm-ostree at some point](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3), \
but for now both are functional in their own ways.


## AI policy

LLMs have led to [mass deforestation](https://www.theguardian.com/environment/ng-interactive/2026/oct/22/finland-google-felling-trees-datacentre), been shown to cause [cognitive debt](https://www.media.mit.edu/publications/your-brain-on-chatgpt), \
and lead people to [commit murder and/or suicide](https://en.wikipedia.org/wiki/Deaths_linked_to_chatbots). 

Their use as "art" is a disgrace against real, *human* artists, \
and to quote [Joanna Maciejewska](https://authorjm.com/):

<div align="center">
  
["I want AI to do my laundry and dishes so that I can do art and writing, \
not for AI to do my art and writing so I can do my laundry and dishes."](https://web.archive.org/web/20261020021722/https://x.com/AuthorJMac/status/1773679197631701238)
</div>
<br>

Regardless of your [opinion](https://arstechnica.com/ai/2026/07/linus-torvalds-to-critics-of-ai-coding-in-linux-fork-it-or-just-walk-away/) on LLMs ability to code, I don't want it near my project. \
If you find a bug or have a suggestion, gladly [share it](https://github.com/CalamityFox/deca/issues/new), \
but please do yourself the grace and write it yourself.
<br>
<br>

## Queer

I can't believe I have to write this, \
but with the latest [witchhunts](https://en.wikipedia.org/wiki/Witch_hunt) against transgender people \
from the likes of the [Trump Administration](https://en.wikipedia.org/wiki/Persecution_of_transgender_people_under_the_second_Trump_administration), the [UK government](https://en.wikipedia.org/wiki/Transgender_rights_in_the_United_Kingdom), \
and [governments across Africa and Eurasia](https://en.wikipedia.org/wiki/LGBTQ_rights_by_country_or_territory) I want to share [Martin Niemöller](https://en.wikipedia.org/wiki/Martin_Niem%C3%B6ller)'s poem, \
after he became disillusioned with the Nazis.

I hope people will someday learn to stick together, \
regardless of the things that make us "different".


<div align="center">
  
[First they came for the Communists\
And I did not speak out\
Because I was not a Communist](https://en.wikipedia.org/wiki/First_They_Came)

[Then they came for the Socialists\
And I did not speak out\
Because I was not a Socialist](https://en.wikipedia.org/wiki/First_They_Came)

[Then they came for the trade unionists\
And I did not speak out\
Because I was not a trade unionist](https://en.wikipedia.org/wiki/First_They_Came)

[Then they came for the Jews\
And I did not speak out\
Because I was not a Jew](https://en.wikipedia.org/wiki/First_They_Came)

[Then they came for me\
And there was no one left\
To speak out for me](https://en.wikipedia.org/wiki/First_They_Came)
</div>
<br>
