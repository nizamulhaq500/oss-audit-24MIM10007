# OSS Vityarthi Project — The Open Source Audit

**Software Audited:** Git  
**Student Name:** Nizam ul Haq  
**Registration Number:** 24MIM10007  
**Slot:** B22  
**Course:** Open Source Software (OSS NGMC) — Units 1–5  
**Institution:** VIT  

---

## About This Project

This repository contains the complete submission for the Open Source Audit capstone project. The project involves a structured audit of **Git** — one of the most widely used open source tools in the world — covering its origin story, license analysis, Linux footprint, FOSS ecosystem, and a comparison with proprietary alternatives.

Alongside the written report, five shell scripts demonstrate practical Linux and bash scripting skills.

---

## Software Chosen: Git

Git is a free and open source distributed version control system licensed under **GPL v2**. It was created by Linus Torvalds in April 2005 after the Linux kernel community lost access to the proprietary BitKeeper tool. Git is now the backbone of virtually all modern software development.

---

## Repository Structure

```
oss-audit-24MIM10007/
├── README.md
├── scripts/
│   ├── script1_system_identity.sh
│   ├── script2_package_inspector.sh
│   ├── script3_disk_auditor.sh
│   ├── script4_log_analyzer.sh
│   └── script5_manifesto_generator.sh
```

---

## Scripts — Description and Usage

### Script 1 — System Identity Report
**File:** `scripts/script1_system_identity.sh`  
**Description:** Displays a welcome screen showing Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, and a message about the OS license.  
**Concepts used:** Variables, command substitution `$()`, echo, output formatting, `/etc/os-release` parsing with grep and cut.

**How to run:**
```bash
bash scripts/script1_system_identity.sh
```

---

### Script 2 — FOSS Package Inspector
**File:** `scripts/script2_package_inspector.sh`  
**Description:** Checks whether Git is installed on the system using dpkg, prints its version and license details, and uses a case statement to display a philosophy note about the package.  
**Concepts used:** if-then-else, case statement, `dpkg -l`, pipe with grep and awk.

**How to run:**
```bash
bash scripts/script2_package_inspector.sh
```

---

### Script 3 — Disk and Permission Auditor
**File:** `scripts/script3_disk_auditor.sh`  
**Description:** Loops through a list of key system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports the size, permissions, owner, and group of each. Also checks for Git's core directory.  
**Concepts used:** For loop, arrays, `ls -ld`, `du -sh`, awk to extract fields, conditional directory check with `[ -d ]`.

**How to run:**
```bash
bash scripts/script3_disk_auditor.sh
```

---

### Script 4 — Log File Analyzer
**File:** `scripts/script4_log_analyzer.sh`  
**Description:** Accepts a log file and keyword as command-line arguments. Reads the file line by line, counts how many lines contain the keyword, and prints the last 5 matching lines. Includes retry logic for empty files.  
**Concepts used:** Command-line arguments (`$1`, `$2`), while IFS= read loop, if-then inside loop, counter variables, grep with tail, empty-file retry logic.

**How to run:**
```bash
bash scripts/script4_log_analyzer.sh /var/log/dpkg.log install
```
Replace `/var/log/dpkg.log` with any log file path, and `install` with any keyword.

---

### Script 5 — Open Source Manifesto Generator
**File:** `scripts/script5_manifesto_generator.sh`  
**Description:** Interactively asks the user three questions and generates a personalised open source philosophy statement, saved to a `.txt` file named after the current user.  
**Concepts used:** `read` for interactive input, string variables and concatenation, file writing with `>` and `>>`, `date` command, alias concept demonstrated in comments.

**How to run:**
```bash
bash scripts/script5_manifesto_generator.sh
```
Follow the prompts and type your answers.

---

## Dependencies

All scripts are written for **bash** on a **Linux system** (tested on Ubuntu 22.04 LTS).

Required tools (all pre-installed on Ubuntu):
- `bash`
- `git`
- `dpkg` (Debian/Ubuntu package manager)
- `awk`, `grep`, `cut`, `du`, `ls`, `uname`, `date`, `whoami`

To install Git on Ubuntu if not already present:
```bash
apt update && apt install -y git
```

---

## How to Clone and Run

```bash
# Clone the repository
git clone https://github.com/Nizamulhaq500/oss-audit-24MIM10007.git

# Enter the directory
cd oss-audit-24MIM10007

# Make all scripts executable
chmod +x scripts/*.sh

# Run any script
bash scripts/script1_system_identity.sh
```

---

## License

This project is submitted as academic coursework for the Open Source Software course at VIT.  
The shell scripts in this repository are released under the **MIT License** — free to use, modify, and share.

---

*Nizam ul Haq | 24MIM10007 | VIT | 2026*
