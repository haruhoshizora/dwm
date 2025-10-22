# DWM 6.6 Setup 🖤

This repository contains a full Arch Linux + DWM 6.6 setup script.  
Follow these steps to set up a minimal Arch system with DWM, essential apps, and configs.

---

## Prerequisites

- Fresh Arch Linux installation (no desktop environment)
- Bootable Arch ISO
- Secure Boot **disabled** in BIOS
- Internet connection (Wi-Fi or Ethernet)
- USB or device with this repository cloned

---

## Installation Steps

### 1. Boot & Install Arch

1. Boot into the Arch ISO.
2. Connect to the internet:
   - Wi-Fi: `iwctl`  
   - Ethernet: plug in cable
3. Run the guided installer:  
   ```bash
   archinstall
   ```
4. Disk configuration:
   - Select “Use a best-effort default partition layout”  
   - Choose your installation disk  
   - Use **ext4** filesystem
5. Bootloader: **GRUB**
6. Set hostname & superuser password
7. Do **not install any extra profiles or applications** unless needed (GUI will be installed later)
8. Kernel selection:
   - Deselect `linux`  
   - Select `linux-lts` (stable kernel, no daily updates)
9. Network configuration: **Use NetworkManager**
10. Timezone: choose your timezone
11. Start the installation

---

### 2. Post-install Steps

1. Reboot and remove the Arch ISO USB.
2. Log in to your system.
3. Optional: clean up EFI partition by removing unnecessary boot entries.

---

### 3. Connect to Internet

Using NetworkManager CLI (`nmcli`):
```bash
nmcli device wifi rescan
nmcli device wifi list
nmcli device wifi connect <network-name> password <network-password>
```

---

### 4. Run the Setup Script

1. Install `git` if not already installed:
```bash
sudo pacman -S git
```
2. Clone this repository:
```bash
git clone <repo-url>
cd <repo-folder>
```
3. Run the installer script with root:
```bash
sudo ./installer.sh
```

The script will:
- Install essential packages and AUR helpers
- Set up DWM + configs
- Copy icons, status bar, and dotfiles
- Build and install DWM

---

### 5. Start DWM

After the script finishes:
```bash
startx
```
Your Arch + DWM environment is ready to use with all configs applied.

---

### Notes

- Always run the installer on a **fresh Arch system**.
- Make sure `setup-files` folder stays in the same directory as `installer.sh`.
- The script assumes you are **running as root** (`sudo` required).
