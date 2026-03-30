# 🗄️ The Open-Source Audit: MySQL

> **VIT Bhopal · Open-Source Software (NGMC Course) · Capstone Project**

| Field | Details |
|---|---|
| **Student** | Saranya Kit |
| **Roll Number** | 24BCY10070 |
| **Subject** | MySQL — Relational Database Management System |
| **Course** | Open Source Software · Units 1–5 |
| **Submission Date** | 30-03-2026 |

---

## 📖 About This Project

This capstone project is a deep audit of **MySQL** — not just as a database, but as a philosophical and historical artefact. The project examines MySQL's origin story, licensing decisions, community dynamics, Linux footprint, and ethical implications to understand how open-source software works, who it benefits, and what it means for the future of computing.

Alongside the written report, this repository contains **five Bash shell scripts** that demonstrate practical Linux skills, each connecting to MySQL's presence on a Linux system and to the open-source principles explored in this course.

---

## 📁 Repository Structure

```
open-source-audit-mysql/
│
├── README.md                          ← You are here
│
└── scripts/
    ├── script1_system_identity.sh         ← System Identity Report
    ├── script2_foss_package_inspector.sh  ← FOSS Package Inspector
    ├── script3_disk_permission_auditor.sh ← Disk and Permission Auditor
    ├── script4_log_analyzer.sh            ← Log File Analyzer
    └── script5_manifesto_generator.sh     ← Open Source Manifesto Generator
```

---

## 🐚 Shell Scripts

All scripts are written in **Bash** and designed to run on any standard Linux system. Make them executable before running:

```bash
chmod +x scripts/*.sh
```

---

### Script 1 — System Identity Report

**File:** `scripts/script1_system_identity.sh`

Displays a formatted system banner showing the Linux distro, kernel version, logged-in user, home directory, uptime, and current date/time. Also notes the OS licence (GPL v2) and MySQL's dual-licensing model — connecting the philosophy of the OS beneath us to the database we are auditing.

**Shell Concepts:** Variables, command substitution `$()`, `echo`/`printf` formatting, `/etc/os-release` parsing.

```bash
./scripts/script1_system_identity.sh
```

**Sample Output:**
```
=======================================================
  OPEN SOURCE AUDIT --- SYSTEM IDENTITY REPORT
  Student: Saranya Kit | Software: MySQL
=======================================================
  Distro  : Ubuntu 22.04.3 LTS
  Kernel  : 5.15.0-91-generic
  User    : saranya | Home: /home/saranya
  Uptime  : up 2 hours, 14 minutes
  Date    : Monday, 30 March 2026 14:32:05
  OS Lic. : GNU General Public License v2 (GPL-2.0)
  MySQL   : Dual-licensed --- GPL v2 + Commercial
=======================================================
```

---

### Script 2 — FOSS Package Inspector

**File:** `scripts/script2_foss_package_inspector.sh`

Checks whether MySQL (or its MariaDB equivalent) is installed, handles both RPM-based (RHEL/Fedora/CentOS) and DPKG-based (Debian/Ubuntu) distributions, and extracts version and licence metadata from the package database. A `case` statement prints a philosophy note tailored to the detected package.

**Shell Concepts:** `if-elif-else`, `case` statement, `rpm -qi`, `dpkg -l`, `grep -E`, `command -v`, pipe redirection with `&>/dev/null`.

```bash
./scripts/script2_foss_package_inspector.sh
```

---

### Script 3 — Disk and Permission Auditor

**File:** `scripts/script3_disk_permission_auditor.sh`

Audits a predefined list of critical system directories — including `/var/lib/mysql` (MySQL's data directory) — reporting permissions, owner, and disk usage for each. A secondary section checks for MySQL-specific config and log file paths. Illustrates concretely why file permissions matter: `/var/lib/mysql` must be owned by the `mysql` service user and must not be world-readable.

**Shell Concepts:** `for` loop over a Bash array, `-d` directory test, `ls -ld` piped through `awk`, `du -sh`, `printf` for columnar output.

```bash
./scripts/script3_disk_permission_auditor.sh
```

---

### Script 4 — Log File Analyzer

**File:** `scripts/script4_log_analyzer.sh`

Reads a log file line by line, counts occurrences of a keyword (default: `error`), and outputs a summary: total lines scanned, matches found, match percentage, and the last 5 matching lines. Includes a fallback mechanism that cycles through known MySQL and system log paths if the specified file is not found. Directly useful for MySQL administration with `/var/log/mysqld.log`.

**Shell Concepts:** `while IFS= read -r` loop, counter variables with `$((...))`, CLI arguments `$1`/`$2`, default value assignment `${2:-"error"}`, `mktemp`, `tail -5`, `awk` for floating-point maths, `rm -f` cleanup.

```bash
# Usage
./scripts/script4_log_analyzer.sh /var/log/mysqld.log error

# With a custom keyword
./scripts/script4_log_analyzer.sh /var/log/syslog warning
```

---

### Script 5 — Open Source Manifesto Generator

**File:** `scripts/script5_manifesto_generator.sh`

Asks three interactive questions and composes a personalised open-source philosophy statement, saved to a file named `manifesto_<username>.txt`. The manifesto text explicitly connects the user's answers to MySQL's history — the GPL v2 licence, the Oracle acquisition, and the community fork into MariaDB. Demonstrates the `alias` concept via inline comments.

**Shell Concepts:** `read -p` for interactive input, string concatenation via variable embedding, file creation with `>` and appending with `>>`, `$()` command substitution, `[ -z ]` input validation, the `alias` concept.

```bash
./scripts/script5_manifesto_generator.sh
```

---

## 📚 Report Summary

The full written report covers four parts:

### Part A — Origin and Philosophy
- The problem MySQL was built to solve (the early web needed an affordable database)
- The GPL v2 and dual-licence model explained in full
- 'Free as in beer' vs 'Free as in freedom' — and how MariaDB proves the distinction matters
- The ethics of open source: who benefits, who contributes, and who profits

### Part B — Linux Footprint
- How MySQL installs on Linux (package managers, from source)
- Key directories: `/var/lib/mysql`, `/etc/my.cnf`, `/var/log/mysqld.log`, and more
- The `mysql` user/group security model — why MySQL never runs as root
- systemd service management (`systemctl start/stop/enable/status mysqld`)
- The update model and Oracle's quarterly Critical Patch Updates

### Part C — The FOSS Ecosystem
- MySQL's open-source dependencies: glibc, OpenSSL, zlib, CMake, Linux kernel
- What MySQL enabled: the LAMP stack, WordPress, Wikipedia, countless web frameworks
- Forks and derivatives: MariaDB, Percona Server
- Governance history: MySQL AB → Sun → Oracle, and the community's response

### Part D — Open Source vs Proprietary (Critical Analysis)
Side-by-side comparison of **MySQL** vs **Microsoft SQL Server** across: cost, security auditability, support, freedom to modify, corporate control, ecosystem, and performance.

**Verdict:** MySQL (or MariaDB) is the clear choice for web applications, SaaS products, and any project needing a reliable relational database without a licence budget. The freedom to fork — demonstrated by MariaDB — is the most powerful protection the GPL provides.

---

## 🔑 Key Concepts Covered

| Concept | Relevance |
|---|---|
| GPL v2 copyleft | Ensures modified MySQL distributions stay open |
| Dual licensing | GPL community + commercial licence for proprietary embedding |
| Free as in freedom vs free as in beer | MySQL is both — until you need the commercial licence |
| The SaaS / ASP loophole | GPL distribution requirement is not triggered by network services |
| The right to fork | MariaDB was legally possible *because* of GPL v2 |
| Principle of least privilege | The `mysql` OS user owns only what it needs |
| Open-source security model | Public CVEs, community patches, transparent fixes |

---

## 🛠️ Requirements

- **OS:** Any Linux distribution (Bash scripts; tested on RHEL/Fedora and Debian/Ubuntu)
- **Shell:** Bash 4.0+
- **Optional:** MySQL or MariaDB installed for Scripts 2, 3, and 4 to produce full output

---

## 📄 Licence

This project — the report and shell scripts — is submitted as academic coursework for the Open-Source Software (NGMC) course at VIT Bhopal. The shell scripts are released under the **MIT Licence** for academic sharing and reuse.

---

## 📚 References

- Widenius, M. & Axmark, D. (2002). *MySQL Reference Manual*. MySQL AB. [dev.mysql.com/doc](https://dev.mysql.com/doc/)
- MySQL Project. *MySQL Community Edition Source Code*. [github.com/mysql/mysql-server](https://github.com/mysql/mysql-server)
- Stallman, R.M. (2002). *Free Software, Free Society*. GNU Press. [gnu.org/philosophy/free-sw.html](https://gnu.org/philosophy/free-sw.html)
- Open Source Initiative. *The Open Source Definition*. [opensource.org/osd](https://opensource.org/osd)
- MariaDB Foundation. *MariaDB History and Governance*. [mariadb.org/about](https://mariadb.org/about/)
- Oracle Corporation. *MySQL 8.0 Reference Manual*. [dev.mysql.com/doc/refman/8.0/en](https://dev.mysql.com/doc/refman/8.0/en/)
- Shotts, W. (2019). *The Linux Command Line, 2nd Edition*. No Starch Press.
- Microsoft Corporation. *SQL Server Documentation*. [docs.microsoft.com/en-us/sql/sql-server](https://docs.microsoft.com/en-us/sql/sql-server/)
- choosealicense.com. *Comparison of open source licences*. [choosealicense.com/appendix](https://choosealicense.com/appendix/)

---

*VIT Bhopal · Open-Source Software (NGMC) · Capstone Report · 2026*
