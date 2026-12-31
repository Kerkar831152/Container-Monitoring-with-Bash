# 🐳 Container Health Monitor

**A lightweight, Linux-based Docker container monitoring tool built with Bash and Linux utilities.**

Container Health Monitor is a hands-on DevOps project designed to monitor the health and resource usage of Docker containers running on a system. It aims to identify stopped containers, detect unexpected failures, track CPU and memory consumption, and generate useful monitoring logs.

The project uses Bash scripting, Linux utilities and the Docker CLI to build a practical monitoring solution while exploring Linux system administration, container management and DevOps automation.

> **Project Status:** 🚧 Under Development

---

## 🎯 Project Objectives

The main objective is to build a lightweight monitoring system that can observe Docker containers and provide useful information about their operational health.

The project focuses on:

- Monitoring running, stopped and restarting containers.
- Tracking container CPU and memory consumption.
- Identifying containers that repeatedly crash or restart.
- Detecting resource usage beyond configurable thresholds.
- Maintaining timestamped monitoring logs.
- Generating alerts when abnormal container behaviour is detected.
- Automating periodic health checks using Linux scheduling tools.
- Understanding Docker architecture and Linux system administration through practical implementation.

---

## ✨ Planned Features

### 1. Container Status Monitoring
- Detect all Docker containers, including stopped containers.
- Display container names, images and current statuses.
- Identify running, stopped and restarting containers.
- Check whether Docker is accessible before performing monitoring operations.

### 2. Resource Monitoring
- Monitor CPU consumption of individual containers.
- Track container memory usage and memory limits.
- Identify containers consuming excessive system resources.
- Support configurable CPU and memory thresholds.

### 3. Crash and Restart Detection
- Identify containers that unexpectedly stop.
- Track container restart counts.
- Detect repeated restarts and possible crash loops.
- Record abnormal container behaviour in monitoring logs.

### 4. Logging and Alerts
- Generate timestamped monitoring logs.
- Maintain a history of detected container failures.
- Record resource threshold violations.
- Display alerts when containers become unhealthy or exceed configured limits.

### 5. Automated Monitoring
- Schedule periodic health checks using Linux Cron.
- Run monitoring scripts automatically at configured intervals.
- Maintain logs across multiple monitoring cycles.
- Support configurable monitoring intervals.

### 6. Docker Health Checks
- Explore Docker's built-in health-check mechanism.
- Identify containers reporting healthy, unhealthy or starting states.
- Include health information in monitoring reports where available.

### 7. Containerized Deployment
- Explore packaging the monitoring application into a Docker image.
- Configure access to the Docker API through the Docker socket.
- Understand container-to-Docker communication and the security implications of socket access.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| **Ubuntu (WSL2)** | Linux development environment |
| **Bash** | Main scripting language |
| **Docker** | Container management and monitoring |
| **Docker CLI** | Retrieve container information and resource statistics |
| **Linux utilities** | Process inspection, text processing and system operations |
| **Cron** | Schedule automated monitoring |
| **Docker Compose** | Explore multi-container configuration where useful |
| **Git & GitHub** | Version control and project collaboration |

### Linux Utilities

The project will use standard Linux command-line utilities, including:

- `ps` – Process inspection.
- `grep` – Search and filter text.
- `awk` – Process structured command output.
- `sed` – Text manipulation.
- `date` – Generate timestamps.
- `tee` – Write output to logs while displaying it.
- `tail` – Read recent log entries.
- `find` – Locate files.
- `sleep` – Control monitoring intervals.

---

## 🏗️ Project Architecture

The intended monitoring workflow:

```text
              Docker Engine
                   |
                   |
             Docker Containers
                   |
                   |
             Docker CLI / API
                   |
                   |
          Container Health Monitor
                   |
          +--------+--------+
          |        |        |
       Status   Resource   Restart
       Checks   Monitoring Detection
          |        |        |
          +--------+--------+
                   |
             Threshold Checks
                   |
          +--------+--------+
          |                 |
       Normal            Abnormal
          |                 |
       Continue          Generate
       Monitoring        Alert
                            |
                       Monitoring
                          Logs
```

The monitoring application will periodically retrieve container information, evaluate its operational state and resource consumption, and record any abnormal behaviour.

---

## 📁 Project Structure

The planned project structure will evolve as features are implemented.

```text
Container_Health_Monitor/
│
├── config/
│   └── thresholds.conf
│
├── logs/
│   └── monitor.log
│
├── scripts/
│   ├── system_info.sh
│   ├── variables.sh
│   ├── conditions.sh
│   ├── loops.sh
│   ├── container_status.sh
│   ├── resource_monitor.sh
│   ├── crash_detector.sh
│   └── health_monitor.sh
│
├── README.md
└── .gitignore
```

*Note: Some files shown above are planned and will be added as development progresses.*

---

## 🚀 Getting Started

### Prerequisites

- Windows with WSL2 enabled, or a native Linux environment.
- Ubuntu or another compatible Linux distribution.
- Docker Engine or Docker Desktop with WSL integration enabled.
- Bash shell.
- Git.

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/Container_Health_Monitor.git
```

### 2. Navigate into the project

```bash
cd Container_Health_Monitor
```

### 3. Verify Docker connectivity

```bash
docker --version
docker ps
```

Docker must be running and accessible to your Linux user.

### 4. Run the container status monitor

```bash
bash scripts/container_status.sh
```

---

## 🗺️ Development Roadmap

Development will follow an incremental approach, with each feature implemented and tested before moving to the next stage.

| Phase | Development | Status |
|---|---|---|
| 1 | Linux environment and project setup | ✅ Completed |
| 2 | Bash scripting fundamentals | ✅ Completed |
| 3 | Docker fundamentals and container lifecycle | ✅ Completed |
| 4 | Initial container status monitoring | 🚧 In Progress |
| 5 | CPU and memory monitoring | ⏳ Planned |
| 6 | Container crash and restart detection | ⏳ Planned |
| 7 | Configurable thresholds and alerts | ⏳ Planned |
| 8 | Timestamped logging and log management | ⏳ Planned |
| 9 | Automated monitoring with Cron | ⏳ Planned |
| 10 | Docker health checks and advanced monitoring | ⏳ Planned |
| 11 | Dockerizing the monitoring application | ⏳ Planned |

---

## 🔐 Security Considerations

- Docker socket access provides powerful control over the Docker environment.
- The monitoring application should use only the permissions necessary for its operations.
- Configuration files should not contain exposed credentials or secrets.
- Monitoring logs should be managed to prevent unnecessary disk consumption.
- Containerized deployment will require careful consideration of Docker socket access.

---

## 📚 Learning Outcomes

This project is intended to provide practical experience with:

- Linux filesystem and permissions.
- Bash scripting and automation.
- Linux processes and system utilities.
- Docker images, containers and lifecycle management.
- Docker CLI and container inspection.
- CPU and memory resource monitoring.
- Error handling and exit codes.
- Log management and automated scheduling.
- Container health checks and failure detection.
- DevOps workflows and containerization.

---

## 💡 Project Philosophy

Rather than relying on a large monitoring framework, this project explores how much useful monitoring functionality can be built using Bash, Linux utilities and Docker's existing capabilities.

The emphasis is on understanding the underlying technology, writing maintainable scripts and gradually developing a functional monitoring system.

---

## 👨‍💻 Author

**Vithal Kerkar**

Computer Science Engineering Student | DevOps & Software Development Enthusiast

GitHub: [@Kerkar831152](https://github.com/Kerkar831152)

---

⭐ If you find this project interesting, feel free to explore its development and follow along as it evolves.
