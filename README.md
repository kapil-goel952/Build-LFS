# Build-LFS

**Build-LFS** is a learning project for assembling a general-purpose graphical Linux distribution from mature open-source components.

It uses **Debian Live** and **live-build** rather than implementing a kernel, desktop environment, or package manager from scratch. The current system targets **Debian 13 (Trixie)**, **amd64**, and the **Xfce desktop**.

> **Distribution branding:** Kapil Linux  
> **Repository:** Build-LFS

---

## Project goals

The goal is to understand how a Linux distribution is assembled, customized, tested, and eventually packaged for other people to use.

The project currently focuses on a bootable graphical Live ISO. Installation to a physical machine, persistence, and broad hardware compatibility still need dedicated configuration and testing.

## Current system

| Area | Current configuration |
|---|---|
| Base | Debian 13 (Trixie) |
| Architecture | amd64 |
| Build system | Debian Live / live-build |
| Desktop | Xfce |
| Display server | X.Org |
| Login manager | LightDM (provided by the Xfce task dependencies) |
| Init system | systemd |
| Networking | NetworkManager |
| Audio | PipeWire and WirePlumber |
| File management | Thunar |
| Browser | Firefox ESR |
| Package management | APT and Synaptic |
| Firmware | Common Linux firmware packages from Debian's non-free-firmware component |
| Virtual testing | QEMU |

The build enables Debian's `main`, `contrib`, `non-free`, and `non-free-firmware` archive components. This allows selected proprietary device firmware to be included where redistribution is permitted by its package licences.

### Important status notes

- The image is a **Live system**; persistence is not configured by default, so changes made during a normal Live session should not be assumed to survive a reboot.
- The Calamares package is included, but a complete installer configuration and end-to-end installation workflow have **not** yet been verified.
- The Debian Installer is explicitly disabled in the current live-build configuration.
- The project currently targets amd64 only. Hardware support still depends on the kernel and firmware available in the selected Debian packages.

---

## Repository structure

```text
Build-LFS/
├── auto/
│   └── config
├── config/
│   ├── binary
│   ├── bootstrap
│   ├── chroot
│   ├── common
│   ├── hooks/
│   ├── includes.chroot/
│   ├── package-lists/
│   └── source
├── scripts/
│   ├── build.sh
│   └── run-qemu.sh
├── .github/
│   └── workflows/
│       └── validate.yml
├── .gitignore
└── README.md
```

- **`auto/config`** is the main live-build configuration entry point. The build script runs it before building.
- **`config/package-lists/`** defines the packages installed in the image.
- **`config/includes.chroot/`** contains files copied into the generated live filesystem.
- **`config/hooks/`** contains live-build hooks used during image creation.
- **`scripts/`** contains the build and QEMU helper scripts.
- **`.github/workflows/validate.yml`** checks shell syntax and runs ShellCheck. It does not build or boot the ISO.

---

## Build requirements

Build from a Debian-based Linux environment. The project has been developed using Ubuntu on WSL 2.

Install the required tools:

```bash
sudo apt update
sudo apt install --yes live-build qemu-system-x86
```

ShellCheck is optional for local development:

```bash
sudo apt install --yes shellcheck
```

A build needs administrator privileges for the live-build stage and can consume substantial disk space. **20 GiB or more of free space is recommended**; the build script warns when less is available.

## Build the ISO

Clone the repository:

```bash
git clone https://github.com/kapil-goel952/Build-LFS.git
cd Build-LFS
```

Make the helper scripts executable:

```bash
chmod +x auto/config scripts/build.sh scripts/run-qemu.sh
```

Start the build:

```bash
./scripts/build.sh
```

The script checks for required commands and sudo access, reports available disk space, runs the live-build configuration, saves build output to `build.log`, and verifies the expected ISO after a successful build.

Expected output:

```text
kapil-linux-amd64.hybrid.iso
```

The generated ISO, build directories, and logs are excluded from Git. Do not commit generated images to the source repository.

If a build fails, inspect `build.log` and look for the **first** package, repository, or configuration error; later errors may only be consequences of that first failure.

---

## Test with QEMU

After building, launch the ISO:

```bash
./scripts/run-qemu.sh
```

The launcher checks that the ISO and QEMU executable exist. It uses KVM acceleration when `/dev/kvm` is accessible and otherwise falls back to QEMU's software emulation.

The defaults are 4096 MiB RAM and 4 virtual CPUs. They can be overridden:

```bash
MEMORY_MB=6144 CPUS=6 ./scripts/run-qemu.sh
```

To test a different ISO:

```bash
ISO_PATH=/path/to/another.iso ./scripts/run-qemu.sh
```

You can also select another QEMU executable with `QEMU_BIN`.

---

## Development and validation

Before submitting changes, run the shell checks locally:

```bash
bash -n scripts/build.sh
bash -n scripts/run-qemu.sh
sh -n auto/config
shellcheck --severity=warning scripts/build.sh scripts/run-qemu.sh auto/config
```

GitHub Actions runs these checks on pushes and pull requests targeting `main`. Passing these checks confirms shell syntax and lint quality only; it does **not** prove that a complete ISO builds, boots, or works on physical hardware. Those checks must be performed separately.

---

## Planned improvements

- Complete and test the Calamares installation workflow.
- Add optional persistent Live USB support.
- Improve branding, wallpapers, themes, and boot visuals.
- Review default applications and package footprint.
- Test networking, audio, graphics, suspend, and common hardware.
- Add repeatable ISO build and boot tests.
- Publish checksummed, versioned ISO releases.

## Project philosophy

Build-LFS focuses on **learning by building**: understanding how existing open-source projects fit together to create a usable Linux desktop. It is not an attempt to rewrite the Linux kernel or duplicate the work of Debian and its upstream projects.

## Licensing

Build-LFS combines Debian packages and other open-source software. Each component remains subject to its own licence and redistribution terms. The licence for the original Build-LFS configuration and scripts will be clarified separately as the project matures.

## Author

**Kapil**  
GitHub: https://github.com/kapil-goel952  
Repository: https://github.com/kapil-goel952/Build-LFS
