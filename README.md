# Server Performance Stats

A Bash script that monitors basic Linux server performance statistics.

## Project URL

https://roadmap.sh/projects/server-stats

## Features

- Total CPU utilization
- Memory usage (used, available and percentage)
- Disk usage (used, available and percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage
- Operating system information
- System uptime
- Load average
- Logged-in users
- Network interface information
- Failed login attempt count (where authentication logs are available)

## Requirements

- Linux operating system
- Bash
- Standard Linux utilities: `ps`, `free`, `df`, `awk`, `uptime`

## Usage

Clone the repository or download the script.

Make it executable:

```bash
chmod +x server-stats.sh
```

Run:

```bash
./server-stats.sh
```

## Environment

Developed and tested on Ubuntu Linux running in VMware Workstation.

## Author

H-FRIN
