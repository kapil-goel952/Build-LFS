# Build-LFS

**Build-LFS** is a project for building a general-purpose graphical Linux distribution by combining mature, open-source components into a bootable system.

The project uses **Debian Live and `live-build`** to assemble the system rather than implementing an operating system completely from scratch. The current distribution is based on **Debian 13 (Trixie)** and uses the **Xfce desktop environment**.

> **Current distribution branding:** Kapil Linux
> **Repository name:** Build-LFS

---

## Overview

The purpose of Build-LFS is to understand how the major components of a Linux desktop operating system fit together and how they can be assembled into a complete, bootable ISO.

Instead of developing a kernel, desktop environment, drivers, and applications from scratch, the project combines existing open-source technologies and configures them into a single system.

The project currently produces a **bootable graphical Linux Live ISO** that can be tested in a virtual machine using QEMU.

---

## What This Project Uses

The current system is built around the following technologies:

* **Debian 13 (Trixie)**
* **Linux kernel**
* **Debian Live**
* **live-build**
* **systemd**
* **Xfce Desktop**
* **X.Org**
* **LightDM**
* **NetworkManager**
* **PipeWire**
* **WirePlumber**
* **Mesa**
* **Thunar**
* **Firefox ESR**
* **Synaptic**
* **Calamares**
* **QEMU**

These components provide the foundation for a usable desktop Linux environment, including graphics, networking, audio, file management, software installation, web browsing, and virtual-machine testing.

---

## Development Environment

The project is currently developed and built using:

* **Windows**
* **WSL 2**
* **Ubuntu**
* **x86-64 architecture**

The build process runs inside the Linux environment provided by WSL 2, while QEMU is used to test the resulting ISO.

---

## Repository Structure

```text
Build-LFS/
├── auto/
│   └── config
│
├── config/
│   ├── package-lists/
│   └── includes.chroot/
│
├── scripts/
│   ├── build.sh
│   └── run-qemu.sh
│
├── .gitignore
└── README.md
```

### `auto/`

Contains the main `live-build` configuration.

The primary configuration file is:

```text
auto/config
```

This defines the basic build parameters such as the Debian release, architecture, ISO type, repositories, and other live-build options.

### `config/`

Contains the operating-system customization used during the build.

Important areas include:

```text
config/package-lists/
```

for package selection and:

```text
config/includes.chroot/
```

for files that need to be included inside the generated system.

### `scripts/`

Contains helper scripts that simplify common tasks.

```text
scripts/build.sh
```

Builds the Linux ISO using the project's live-build configuration.

```text
scripts/run-qemu.sh
```

Launches the generated ISO with QEMU for testing.

---

## Building the System

Clone the repository:

```bash
git clone https://github.com/kapil-goel952/Build-LFS.git
cd Build-LFS
```

Make sure the build script is executable:

```bash
chmod +x scripts/build.sh
```

Start the build:

```bash
./scripts/build.sh
```

The build process uses the configuration stored in `auto/` and `config/` to create the bootable Linux image.

> The generated ISO is intentionally excluded from Git so that large build artifacts do not become part of the source repository.

---

## Testing with QEMU

After a successful build, the generated ISO can be tested using QEMU.

Make the test script executable:

```bash
chmod +x scripts/run-qemu.sh
```

Run:

```bash
./scripts/run-qemu.sh
```

This allows the system to be tested in a virtual machine without installing it on physical hardware.

---

## Current Features

The current Build-LFS system includes:

* Bootable Linux Live ISO
* Graphical Xfce desktop environment
* Linux kernel
* systemd-based system
* NetworkManager networking
* PipeWire audio
* File management with Thunar
* Firefox ESR web browser
* Software/package management
* Synaptic
* Calamares installer framework
* QEMU-based virtual-machine testing

---

## Project Goals

The project is intended to grow gradually from a basic Debian-based live system into a more customized Linux distribution.

Planned areas of development include:

* Custom branding and identity
* Custom wallpaper and themes
* Custom boot screen
* Better desktop customization
* Customized application selection
* Improved Calamares configuration
* Hardware and compatibility testing
* More automated and reproducible builds
* GitHub Actions based build automation
* Versioned ISO releases

---

## Philosophy

Build-LFS focuses on **learning by building**.

The project is not intended to replace the Linux kernel or recreate every operating-system component independently. Instead, it explores how existing open-source technologies can be integrated, configured, customized, and packaged into a complete Linux desktop system.

This approach makes it possible to understand:

* how a Linux distribution is assembled,
* how packages become part of a live filesystem,
* how bootable ISO images are generated,
* how desktop components interact,
* and how a collection of open-source projects becomes a usable operating system.

---

## Project Status

Build-LFS is an **active development project**.

The current build produces a Debian-based graphical Linux Live environment using the Xfce desktop and a collection of common desktop applications and system components.

The project is currently focused on improving customization, automation, testing, and the overall user experience.

---

## Name

The GitHub repository is named:

**Build-LFS**

The distribution currently uses the internal/system branding:

**Kapil Linux**

The repository name is retained as the project's development name.

---

## License

Build-LFS combines software and components from Debian and other open-source projects. Each external component remains subject to its own license.

The licensing terms for the original Build-LFS configuration, scripts, and documentation will be defined separately as the project matures.

---

## Author

**Kapil**

GitHub:
https://github.com/kapil-goel952

Repository:
https://github.com/kapil-goel952/Build-LFS
