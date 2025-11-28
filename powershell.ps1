###############################################################################
# 🧰 TASKLEISTE & STARTMENÜ FIX – WINDOWS 11
# Autor: Dom (KOALA)
# Beschreibung:
# Repariert Explorer, Taskleiste und StartMenuExperienceHost-Prozess nach
# Windows-Upgrade oder Shell-Fehlern.
###############################################################################

# 🔹 Stoppe den Windows-Explorer-Prozess (beendet die Taskleiste und Desktop)
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue

# 🔹 Starte den Windows-Explorer-Prozess neu (stellt Taskleiste & Desktop wieder her)
Start-Process explorer

###############################################################################
# 🔹 Registriere die Shell-Komponenten neu (für Taskleiste & Startmenü)
###############################################################################

# Registriert den Windows ShellExperienceHost (zuständig für Taskleiste, Widgets, Action Center)
Get-AppxPackage Microsoft.Windows.ShellExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Registriert den StartMenuExperienceHost (zuständig für Startmenü)
Get-AppxPackage Microsoft.Windows.StartMenuExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

###############################################################################
# 🔹 Zusätzlicher Schritt: Prozesse sauber stoppen, falls sie hängen
###############################################################################

# Stoppt Explorer und Shell-Prozesse, falls sie noch aktiv oder eingefroren sind
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Stop-Process -Name StartMenuExperienceHost -Force -ErrorAction SilentlyContinue
Stop-Process -Name ShellExperienceHost -Force -ErrorAction SilentlyContinue

###############################################################################
# 🔹 Erneute Registrierung der Haupt-Shell-Komponenten
###############################################################################

# Registriert ShellExperienceHost erneut
Get-AppxPackage Microsoft.Windows.ShellExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Registriert StartMenuExperienceHost erneut
Get-AppxPackage Microsoft.Windows.StartMenuExperienceHost | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml"
}

# Starte Explorer wieder, damit Taskleiste & Startmenü geladen werden
Start-Process explorer

###############################################################################
# 🔹 Optional: Alle System-Apps global neu registrieren (größerer Reparaturlauf)
###############################################################################

# Dieser Befehl registriert ALLE AppX-Pakete (UWP-Apps & Systemkomponenten)
# Das kann einige Minuten dauern, ist aber der "Deep Repair" Schritt
Get-AppxPackage -AllUsers | Foreach {
    Add-AppxPackage -DisableDevelopmentMode -Register "$($_.InstallLocation)\AppXManifest.xml" -ErrorAction SilentlyContinue
}

###############################################################################
# 🔹 Letzter Schritt: Cache-Ordner des Startmenüs löschen
###############################################################################

# Löscht den beschädigten Cache-Ordner vom StartMenuExperienceHost
# Windows erstellt ihn automatisch beim nächsten Login neu
Remove-Item "$env:LOCALAPPDATA\Packages\Microsoft.Windows.StartMenuExperienceHost_cw5n1h2txyewy" -Recurse -Force -ErrorAction SilentlyContinue

###############################################################################
# 🔹 Hinweis:
# Nach diesem Script → PC neu starten oder ab-/anmelden.
# Danach sollte Taskleiste und Startmenü vollständig funktionieren.
###############################################################################
