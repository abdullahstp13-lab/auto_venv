# Auto Venv Daemon
**Made by Abdullah Malik**

Auto Venv Daemon is a Bash script that automatically:
- Detects new Python files in your chosen folder
- Creates a virtual environment for each project
- Installs dependencies from `requirements.txt`
- Runs the file instantly

It runs **in the background** and requires **no manual setup** for each project.

---

## Features
✅ Automatic virtual environment creation  
✅ Auto dependency installation  
✅ Continuous background monitoring  
✅ Works on Kali Linux, Ubuntu, Debian-based systems  
✅ Lightweight & fast  

---

## Requirements
**System Packages:**
```bash
sudo apt-get update
sudo apt-get install -y inotify-tools python3 python3-venv python3-pip

