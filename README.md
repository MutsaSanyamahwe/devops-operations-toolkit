# DevOps Operations Toolkit

A modular, Bash-based Linux operations toolkit designed to automate routine system administration tasks and simplify common DevOps operations through an interactive command-line interface.

## Overview

The DevOps Operations Toolkit brings together essential Linux administration and operational tasks into a single command-line application.

Built with Bash on Ubuntu Linux, the toolkit provides a modular approach to system operations, separating functionality into dedicated scripts for system information, file management, backup management, deployment and system monitoring.

The project explores practical Linux administration, shell scripting, automation and the foundations of infrastructure management.

## Features

### 1. System Information
- Retrieve system and environment information.
- Display the current user and hostname.
- Inspect operating system and kernel details.

### 2. File Management
- Create files and directories.
- Check file and directory existence.
- List directory contents.
- Handle invalid input and operation failures.

### 3. Backup Management
- Create compressed backups of directories.
- Generate timestamped backup archives.
- List available backups.
- Verify backup archive integrity.

### 4. Deployment Automation

- Deploy application files to a staging environment.
- Promote tested staging files to production.
- Check staging and production deployment status.
- Record successful deployment events with timestamps.
- View deployment logs.

### 5. System Monitoring
- Inspect running processes.
- Monitor system resource utilisation.
- Retrieve system performance information.
- Display relevant operational metrics.

## Project Structure

```text
devops-operations-toolkit/
├── main.sh
├── scripts/
│   ├── system_info.sh
│   ├── file_manager.sh
│   ├── backup.sh
│   ├── deployment.sh
│   └── monitoring.sh
├── config/
│   └── settings.conf
├── logs/
├── backups/
├── application/
├── .gitignore
└── README.md
```

## Technologies

| Technology | Purpose |
|---|---|
| Bash | Shell scripting and automation |
| Ubuntu Linux | Development and execution environment |
| Git | Version control |
| GitHub | Source code hosting |

## Getting Started

### Prerequisites
- Linux environment or WSL2 with Ubuntu.
- Bash shell.
- Git.

### Installation

Clone the repository:

```bash
git clone git@github.com:MutsaSanyamahwe/devops-operations-toolkit.git
```

Navigate into the project directory:

```bash
cd devops-operations-toolkit
```

Make the scripts executable:

```bash
chmod u+x main.sh scripts/*.sh
```

Launch the toolkit:

```bash
./main.sh
```

## Engineering Concepts

This project demonstrates practical application of:

- Linux filesystem management and permissions.
- Bash scripting, functions, loops and conditional logic.
- Process execution and command substitution.
- Exit statuses and error handling.
- Shell-based automation.
- Modular script organisation.
- Git branching, commits and remote repository management.

## Project Goals

The toolkit aims to demonstrate how individual Linux commands can be combined into reusable automation workflows.

It also serves as a foundation for exploring more advanced DevOps practices, including networking, containerisation, CI/CD pipelines, cloud infrastructure and infrastructure as code.

## Author

**Mutsa Sanyamahwe**

[GitHub Profile](https://github.com/MutsaSanyamahwe)
