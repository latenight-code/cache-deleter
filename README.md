<h1 align="center">Cache Deleter</h1>

<p align="center">
  <img
    src="https://readme-typing-svg.demolab.com/?font=Fira+Code&weight=700&size=24&duration=2500&pause=800&color=00F7FF&center=true&vCenter=true&width=800&lines=Clean+cache+files+fast;Remove+temporary+system+clutter;Simple.+Lightweight.+Useful.;Built+for+better+Windows+maintenance"
    alt="Typing SVG"
  />
</p>

<p align="center">
  <img
    width="380"
    alt="LC Devs Logo"
    src="https://github.com/user-attachments/assets/26110fe3-b842-4b96-a8c4-39be2119cc77"
  />
</p>

<p align="center">
  <a href="https://www.lc-devs.dk/">
    <img src="https://img.shields.io/badge/Website-LC--Devs-00F7FF?style=for-the-badge&logo=googlechrome&logoColor=black" />
  </a>
  <img src="https://img.shields.io/badge/PowerShell-Ready-5391FE?style=for-the-badge&logo=powershell&logoColor=white" />
  <img src="https://img.shields.io/badge/Windows-Cleanup-0078D6?style=for-the-badge&logo=windows&logoColor=white" />
  <img src="https://img.shields.io/badge/Status-Active-00F7FF?style=for-the-badge" />
</p>

---

About
Cache Deleter is a lightweight PowerShell cleanup script built to remove unnecessary cache and temporary files from Windows systems.

The goal is simple: clean up useless clutter, improve basic maintenance, and make system cleanup quick without forcing the user to manually download or set up anything complicated.

This project is part of the LC-Devs tool collection.

---

Features
Cleans temporary cache files
Removes unnecessary system clutter
Runs directly from PowerShell
No manual download required
Lightweight and simple to use
Built for Windows maintenance
Easy to update and extend

---

Quick Run
Run this command in PowerShell:

irm https://raw.githubusercontent.com/latenight-code/cache-deleter/main/cache-deleter.ps1 | iex


Only run scripts from sources you trust.

---

Safer Run
If you want to download the script first and run it manually, use this:

irm https://raw.githubusercontent.com/latenight-code/cache-deleter/main/cache-deleter.ps1 -OutFile cache-deleter.ps1
powershell -ExecutionPolicy Bypass -File .\cache-deleter.ps1


---

Recommended Usage
For best results, open PowerShell as Administrator before running the script.

Start-Process powershell -Verb runAs


Then run:

irm https://raw.githubusercontent.com/latenight-code/cache-deleter/main/cache-deleter.ps1 | iex


---

Requirements
Windows 10 or Windows 11
PowerShell 5.1 or newer
Internet connection
Administrator permissions recommended

---

What It Is For
Cache Deleter is useful for:

Quick system cleanup
Removing temporary files
Cleaning old cache data
Basic maintenance
Keeping a Windows machine cleaner

---

Important Notes
This script is designed for cleanup and maintenance.

Before running any cleanup tool:

Make sure you understand what the script does
Do not run unknown scripts from random sources
Run as Administrator only if you trust the script
Keep backups of important files

---

Manual Installation
Clone the repository:

git clone https://github.com/latenight-code/cache-deleter.git
cd cache-deleter


Run the script:

powershell -ExecutionPolicy Bypass -File .\cache-deleter.ps1


---

Website
<p align="center">
  <a href="https://www.lc-devs.dk/">
    <img src="https://img.shields.io/badge/Visit-LC--Devs.dk-00F7FF?style=for-the-badge&logo=googlechrome&logoColor=black" />
  </a>
</p>

---

Credits
Built and maintained by LC-Devs.
