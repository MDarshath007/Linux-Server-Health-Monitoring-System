# Linux Server Health Monitoring System

A lightweight Linux system monitoring tool built using **Bash scripting**. It collects basic system resource usage, checks predefined thresholds, displays the system health status, and stores monitoring reports in a log file.

## Features

- **CPU Monitoring:** Tracks CPU utilization using `vmstat`.
- **Memory Monitoring:** Reports memory usage percentage.
- **Disk Monitoring:** Checks filesystem disk utilization.
- **Health Status:** Displays `HEALTHY` or `WARNING` based on configured thresholds.
- **Logging:** Saves timestamped monitoring reports to a log file.
- **Lightweight:** Uses standard Linux command-line utilities.

## Technologies Used

- Ubuntu Linux
- Bash Shell Scripting
- `vmstat`
- `free`
- `df`
- `awk`
- `bc`

## Project Structure

```text
linux-server-monitoring/
│
├── monitor.sh
│
├── logs/
│   └── system-health.log
│
└── README.md
```

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/MDarshath007/linux-server-monitoring.git
```

### 2. Navigate to the Project Directory

```bash
cd linux-server-monitoring
```

### 3. Give Execution Permission

```bash
chmod +x monitor.sh
```

### 4. Run the Monitoring Script

```bash
./monitor.sh
```

## Sample Output

```text
==================================
      LINUX HEALTH MONITOR
==================================
Time: 2026-12-18 16:12:23
CPU Usage: 0%
Memory Usage: 23%
Disk Usage: 1%
----------------------------------
System Status: HEALTHY
==================================
```

*Actual resource usage will vary depending on system activity.*

## Health Check Logic

The script checks CPU, memory, and disk utilization against a configured threshold.

| Condition | System Status |
|---|---|
| All metrics below 80% | HEALTHY |
| Any metric exceeds 80% | WARNING |

The threshold can be modified in the Bash script.

## Log Monitoring

Each execution appends a timestamped report to:

```text
logs/system-health.log
```

To view the monitoring history:

```bash
cat logs/system-health.log
```

## Learning Outcomes

Through this project, I gained practical experience with:

- Linux system resource monitoring.
- Bash scripting and command-line utilities.
- Reading and processing command output using `awk`.
- Conditional statements and threshold-based checks.
- File handling and log management.
- Executing scripts in an Ubuntu Linux environment.

## Environment

Developed and tested using Ubuntu on Windows Subsystem for Linux (WSL2).

## Future Improvements

- Email or alert notifications when resource usage exceeds thresholds.
- Additional system metrics and monitoring features.
- Improved monitoring and reporting capabilities.
