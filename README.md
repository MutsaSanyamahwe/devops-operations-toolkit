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
- Display memory usage and availability.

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

- View CPU system load averages.
- Inspect memory and swap usage.
- Display filesystem disk utilisation.
- Inspect running processes and resource consumption.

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
│   └── toolkit.log
├── backups/
├── application/
│   └── app.sh
├── deployment/
│   ├── staging/
│   └── production/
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

## How It Works

The toolkit uses a modular architecture, with `main.sh` serving as the main entry point. When launched, it displays an interactive menu that allows users to select different system administration tasks.

Each menu option executes a dedicated Bash script responsible for a specific area of functionality, such as system information, file management, backups, deployment or system monitoring.

This separation keeps the toolkit organised, makes individual modules easier to maintain and allows functionality to be extended without placing all operations in a single script.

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

## Engineering Concepts

This project demonstrates practical application of:

- Linux filesystem management and permissions.
- Bash scripting, loops and conditional logic.
- Input validation and error handling.
- Command substitution and environment-independent paths.
- Process inspection and system resource reporting.
- File archiving, compression and archive integrity verification.
- Timestamped backups and deployment logs.
- Modular script organisation.
- Git commits and remote repository management.

## Project Goals

The toolkit aims to demonstrate how individual Linux commands can be combined into reusable automation workflows.

It also serves as a foundation for exploring more advanced DevOps practices, including networking, containerisation, CI/CD pipelines, cloud infrastructure and infrastructure as code.

## Author

**Mutsa Sanyamahwe**

[GitHub Profile](https://github.com/MutsaSanyamahwe)
