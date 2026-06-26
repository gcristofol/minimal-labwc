# Minimalist Labwc Wayland Configuration

A minimal, manually crafted stacking Wayland session inspired by Openbox. Built from scratch, one configuration file at a time, to ensure maximum control and performance.

## 🛠️ Components So Far
* **Window Manager / Compositor:** `labwc`
* **Default Terminal:** `xfce4-terminal`
* **Browser:** `firefox`
* **Authentication Agent:** Polkit GNOME (`policykit-1-gnome`)

---

## ⌨️ Keyboard Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` | Launch XFCE Terminal |
| `Super + B` | Launch Firefox |
| `Super + Shift + E` | Exit / Logout of Session |

---

## 🚀 Installation & Deployment

This repository utilizes a `Makefile` to safely handle configuration deployments via symbolic links. Any edits made in your active environment will update your Git workspace automatically.

### 1. Prerequisites
Ensure you have the core packages installed on your system:
```bash
# Debian / Ubuntu example
sudo apt install labwc xfce4-terminal firefox policykit-1-gnome
