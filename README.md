[![Build Custom Image](https://github.com/vst-name/ublue-aurora-dx/actions/workflows/build.yml/badge.svg)](https://github.com/vst-name/ublue-aurora-dx/actions/workflows/build.yml)


![Screenshot of the image](./media/screenshot.png "Desktop")
# Purpose

Personal [Aurora](https://getaurora.dev/) DX image for an ASUS TUF Dash F15 (Intel + NVIDIA RTX 3070 Laptop), with extra packages and tweaks from `build_files/`.

Base image: `ghcr.io/ublue-os/aurora-dx-nvidia-open:stable` (NVIDIA open kernel modules).

Switch an existing Fedora Atomic / Universal Blue install to it: `sudo bootc switch ghcr.io/vst-name/ublue-aurora-dx:latest`

# Prerequisites

Working knowledge in the following topics:

- Containers
  - https://www.youtube.com/watch?v=SnSH8Ht3MIc
  - https://www.mankier.com/5/Containerfile
- bootc
  - https://containers.github.io/bootc/
- Fedora Silverblue (and other Fedora Atomic variants)
  - https://docs.fedoraproject.org/en-US/fedora-silverblue/
- Github Workflows
  - https://docs.github.com/en/actions/using-workflows

# Community

- [**bootc discussion forums**](https://github.com/containers/bootc/discussions) - Nothing in this template is ublue specific, the upstream bootc project has a discussions forum where custom image builders can hang out and ask questions.
- Index your image on [artifacthub.io](https://artifacthub.io), use the `artifacthub-repo.yml` file at the root to verify yourself as the publisher. 

## Community Examples

- [m2os](https://github.com/m2giles/m2os)
- [bos](https://github.com/bsherman/bos)
- [homer](https://github.com/bketelsen/homer/)
