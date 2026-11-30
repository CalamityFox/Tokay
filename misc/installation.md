### ISO builds

ISO builds will come at some point, but I'm focusing on making **deca** actually work first. \
Follow [#6](https://github.com/CalamityFox/deca/issues/6) for updates.

### Rebasing

You can [rebase](https://docs.fedoraproject.org/en-US/atomic-desktops/updates-upgrades-rollbacks/#rebasing) to **deca** from any existing [`rpm-ostree`](https://coreos.github.io/rpm-ostree) or [`bootc`](https://bootc.dev) system. \
Apps and data stored in `/home` persists across deployments.

First you should pin your current deployment. \
This ensures that if you run into any issues with **deca** \
you can [rollback](https://docs.fedoraproject.org/en-US/bootc/manual-rollbacks) to your previous deployment: \
`sudo ostree admin pin 0`

Then either rebase with rpm-ostree: \
`rpm-ostree rebase ostree-unverified-registry:ghcr.io/calamityfox/deca`

OR rebase with bootc: \
`bootc switch --enforce-container-sigpolicy ghcr.io/calamityfox/deca`

Using ostree is more reliable if you plan to [layer](https://docs.fedoraproject.org/en-US/iot/adding-layered) additional packages.

[Bootc *may* replace rpm-ostree at some point](https://discussion.fedoraproject.org/t/why-replace-ostree-with-bootc-doesnt-ostree-do-its-job-well/147103/3), \
but for now both are functional in their own ways.
