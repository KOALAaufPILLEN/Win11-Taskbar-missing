
# 🧰 Taskbar & Start Menu Fix – Windows 11

**Author:** Dom (KOALA)  
**Purpose:** Repair the Windows Explorer, Taskbar, and `StartMenuExperienceHost` after a Windows upgrade or shell-related issues (e.g., frozen taskbar, missing Start menu, non-responsive ShellExperienceHost).

---

## ✨ What this script does

- Stops and restarts **Explorer** to refresh the taskbar & desktop.
- Re-registers:
  - `Microsoft.Windows.ShellExperienceHost`
  - `Microsoft.Windows.StartMenuExperienceHost`
- Optionally performs a **deep repair** by re-registering **all AppX packages** for all users.
- Clears the **Start Menu cache** so Windows can rebuild it cleanly on next sign-in.

---

## 🖥️ Supported & tested

- **Windows 11** (22H2 / 23H2 / 24H2)
- PowerShell **5.x / 7.x** (Run as Administrator recommended)

> It may also help on Windows 10 for Start menu/Explorer issues, but the package names and behavior are primarily tuned for Windows 11.

---

## ⚠️ Warnings & prerequisites

- **Run PowerShell as Administrator** for best results (especially for `-AllUsers` re-registration and removing cache).
- The **Deep Repair** step (`Get-AppxPackage -AllUsers`) can take several minutes and temporarily spike CPU/disk usage.
- Re-registering AppX packages touches **system components**. If you're in a managed enterprise environment, check with IT policies first.
- After the script finishes, **restart** the PC or **sign out/in** to finalize changes.

---

## 🚀 Usage

1. Save the script as `Fix-Taskbar-StartMenu.ps1`.
2. Open **PowerShell** as **Administrator**.
3. Run:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\Fix-Taskbar-StartMenu.ps1
  
