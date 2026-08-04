# DevOps Intern Final Assessment

**Name:** Muhammad Aqib Rauf
**Date:** August 4, 2026

## Project Description

This repository is a small, realistic DevOps pipeline built as part of the Springer Capital DevOps internship final assessment. It demonstrates Git/GitHub usage, Linux scripting, Docker containerization, CI/CD with GitHub Actions, job deployment with Nomad, and log monitoring with Grafana Loki. Each step produces real output that feeds into the next.

![CI](https://github.com/<your-username>/devops-intern-final/actions/workflows/ci.yml/badge.svg)

---

## 1. Git & GitHub Setup

- Public repository initialized with this README.
- `hello.py` prints `"Hello, DevOps!"`.

Run it directly:
```bash
python hello.py
```

---

## 2. Linux & Scripting Basics

`scripts/sysinfo.sh` prints the current user, current date, and disk usage.

Make it executable and run:
```bash
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh
```

---

## 3. Docker Basics

`Dockerfile` containerizes `hello.py` using a slim Python 3.11 base image.

Build and run locally:
```bash
docker build -t hello-devops .
docker run --rm hello-devops
```

Expected output:
```
Hello, DevOps!
```

---

## 4. CI/CD with GitHub Actions

`.github/workflows/ci.yml` automatically runs `python hello.py` on every push to `main`.

Check the **Actions** tab on GitHub to see pipeline runs. The status badge above reflects the latest run.

---

## 5. Job Deployment with Nomad

`nomad/hello.nomad` defines a `service`-type job that runs the `hello-devops` Docker image with minimal CPU/memory allocation.

Run it (requires a local Nomad agent in dev mode):
```bash
nomad agent -dev &
nomad job run nomad/hello.nomad
nomad job status hello
```

---

## 6. Monitoring with Grafana Loki

`monitoring/loki_setup.txt` documents how Loki and Grafana were started locally, how the container's logs were forwarded to Loki via the Docker logging driver, and the command used to query logs.

---

## 7. Extra Credit (Optional)

Not attempted in this submission — focused on completing the core 6 steps thoroughly.

---

## Repository Structure

```
devops-intern-final/
├── README.md
├── hello.py
├── Dockerfile
├── scripts/
│   └── sysinfo.sh
├── .github/
│   └── workflows/
│       └── ci.yml
├── nomad/
│   └── hello.nomad
└── monitoring/
    └── loki_setup.txt
```
