
###############################################################################
# 🧰 TASKBAR & START MENU FIX – WINDOWS 11
# Author: Dom (KOALA)
# Description:
# Repairs Explorer, Taskbar, and StartMenuExperienceHost process after
# Windows upgrades or shell-related issues.
###############################################################################

# 🔹 Stop the Windows Explorer process (terminates taskbar and desktop)
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue

# 🔹 Restart the Windows Explorer process (restores taskbar & desktop)
Start-Process explorer

###############################################################################
# 🔹 Re-register shell components (for Taskbar & Start Menu)
###############################################################################

# Re-register Windows ShellExperienceHost (responsible for taskbar, widgets, action center)
Get-AppxPackage Microsoft.Windows.ShellExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Re-register StartMenuExperienceHost (responsible for Start Menu)
Get-AppxPackage Microsoft.Windows.StartMenuExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

###############################################################################
# 🔹 Additional step: cleanly stop processes if they are hanging
###############################################################################

# Stops Explorer and shell processes if they are still active or frozen
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Stop-Process -Name StartMenuExperienceHost -Force -ErrorAction SilentlyContinue
Stop-Process -Name ShellExperienceHost -Force -ErrorAction SilentlyContinue

###############################################################################
# 🔹 Re-register core shell components again
###############################################################################

# Re-register ShellExperienceHost again
Get-AppxPackage Microsoft.Windows.ShellExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Re-register StartMenuExperienceHost again
Get-AppxPackage Microsoft.Windows.StartMenuExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Start Explorer again so the taskbar & Start Menu are loaded
Start-Process explorer

###############################################################################
# 🔹 Optional: Globally re-register all system apps (larger repair run)
###############################################################################

# This command re-registers ALL AppX packages (UWP apps & system components)
# This can take several minutes and acts as the "Deep Repair" step
Get-AppxPackage -AllUsers | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml" -ErrorAction SilentlyContinue
}

###############################################################################
# 🔹 Final step: Delete the Start Menu cache folder
###############################################################################

# Removes the corrupted cache folder of StartMenuExperienceHost
# Windows will recreate it automatically at the next sign-in
Remove-Item "$env:LOCALAPPDATA\Packages\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy" -Recurse -Force -ErrorAction SilentlyContinue

###############################################################################
# 🔹 Note:
# After running this script → restart the PC or sign out/in.
# The taskbar and Start Menu should then function properly.
###############################################################################
``
