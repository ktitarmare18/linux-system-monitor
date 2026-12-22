
# Linux System Monitoring & Automation

## Project Overview
A Bash-based Linux system monitoring tool that collects
server health metrics and generates automated reports.

## Features
- CPU utilization monitoring
- RAM usage monitoring
- Disk space monitoring
- System load monitoring
- Network connectivity check
- SSH service health check
- Configurable alert thresholds
- Timestamped log reports
- Automated execution using Cron

## Technologies
- Ubuntu Linux
- Bash Scripting
- Git & GitHub
- Cron
- Linux System Utilities

## Installation

```bash
sudo apt update
sudo apt install git curl bc sysstat -y
```

## Usage

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd linux-system-monitor

chmod +x scripts/system_monitor.sh

./scripts/system_monitor.sh
```

## Automation

Run the script every 5 minutes using Cron.

## Project Learning
- Linux system administration
- Bash scripting
- Server monitoring
- Task automation
- Log management
- Basic troubleshooting

## Future Improvements
- Email alerts
- Docker deployment
- Prometheus integration
- Grafana dashboards
- AWS CloudWatch integration
