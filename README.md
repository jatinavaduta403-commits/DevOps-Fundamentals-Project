# DevOps Fundamentals Project

**Project Title:** Cloud-Based Linux Server Deployment with GitHub Version Control and Automation
**Student Name:** Jatin Avaduta
**Batch Code:** A531

## Project Overview
I am a Junior DevOps Engineer at ABC Technologies, and my task was to host the company's internal project website on an AWS cloud server. For this project I built the network on AWS, launched an Ubuntu server, installed Apache, and deployed a simple webpage that is reachable through the server's public IP address.

Beyond hosting the site, I wrote three Bash scripts to automate routine work (a server health check, an Apache service monitor and a website backup) and produced a log report from the system logs. All the work was tracked with Git, using a feature branch that I merged into main, and pushed to this GitHub repository.

## AWS Architecture
Region: Asia Pacific (Sydney) ap-southeast-2, availability zone ap-southeast-2c.

Traffic flow: Internet -> Internet Gateway -> Route Table -> Public Subnet -> Security Group -> EC2 instance.

| Component | Name | Details |
|---|---|---|
| VPC | project-vpc | CIDR 10.0.0.0/16 |
| Public subnet | project-public-subnet | CIDR 10.0.0.0/24, auto-assign public IPv4 enabled |
| Internet Gateway | project-igw | Attached to project-vpc |
| Route table | project-public-rt | Route 0.0.0.0/0 pointing to the Internet Gateway, associated with the public subnet |
| Security group | project-web-sg | Inbound: SSH (22) from my IP only, HTTP (80) from anywhere. Outbound: all traffic |
| EC2 instance | project-ubuntu-server | Ubuntu Server 26.04 LTS, t3.micro, key pair project-key |

Why it is designed this way: the route to the Internet Gateway is what makes the subnet public, SSH is limited to my IP because administration access should be restricted, and HTTP is open to everyone because a website has to be publicly reachable.

## Installation Steps
1. Created the VPC, public subnet, Internet Gateway, route table and security group in the AWS console.
2. Launched an Ubuntu 26.04 LTS t3.micro EC2 instance inside the public subnet with a new key pair.
3. Connected to the instance over SSH from my terminal.
4. Updated and upgraded the operating system, then installed Git, Apache, Curl and Vim.
5. Verified the installed versions and checked that the Apache service was active.
6. Created index.html with my name, batch code, date and the message "Hosted on AWS Ubuntu Server", and copied it to /var/www/html.
7. Opened the EC2 public IP in a browser to confirm the page loads.
8. Initialised a Git repository, committed index.html, created the branch feature/add-scripts, wrote the three scripts there, committed them, and merged the branch into main.
9. Pushed the project to the GitHub repository using a personal access token.
10. Generated log-report.txt from the system logs and added the README, screenshots and project report.

## Commands Used
**Connecting and system setup**
- `ssh -i project-key.pem ubuntu@<EC2-PUBLIC-IP>` connects to the server.
- `sudo apt update` refreshes the package list.
- `sudo apt upgrade -y` installs newer versions of installed packages.
- `sudo apt install -y git apache2 curl vim` installs the required software.
- `sudo systemctl enable --now apache2` starts Apache and makes it start on boot.
- `sudo systemctl status apache2` checks that Apache is active (running).
- `git --version`, `apache2 -v`, `curl --version`, `vim --version` verify the installations.

**Website**
- `mkdir`, `cd`, `ls` for working with folders.
- `sudo cp index.html /var/www/html/index.html` deploys the page to Apache's web folder.

**Git and GitHub**
- `git config --global user.name` and `user.email` set my identity.
- `git init` creates the repository and `git branch -M main` names the main branch.
- `git add .` stages files and `git commit -m "message"` saves a snapshot.
- `git checkout -b feature/add-scripts` creates and switches to a new branch.
- `git checkout main` and `git merge feature/add-scripts` merge the branch into main.
- `git log --oneline --graph` shows the commit history.
- `git remote add origin <url>` and `git remote set-url origin <url>` connect the repository to GitHub.
- `git push -u origin main` uploads the project and `git pull origin main` downloads changes.

**Scripts and logs**
- `chmod +x script.sh` makes a script executable.
- `sudo systemctl stop apache2` stops Apache, used to test the monitor script.
- `tar -czf` compresses the website for backup.
- `grep` searches log files and `journalctl -p err` / `-p warning` reads system errors and warnings.
- `top`, `free -h`, `df -h`, `who`, `ps aux`, `uptime -p` are used by the health check script.

## Bash Scripts
- **health-check.sh** prints CPU usage, memory usage, disk usage, logged-in users, running processes and server uptime.
- **apache-monitor.sh** checks whether Apache is active. If it is stopped, it restarts it and prints a success message.
- **backup.sh** compresses /var/www/html into a tar.gz file with a timestamp in its name and stores it in the Backup folder in the home directory.
- **log-report.sh** is a helper script that creates log-report.txt.

## Log Report Summary
log-report.txt covers failed login attempts, SSH login activity, system errors and warnings.
- **Failed logins:** none were recorded. SSH is restricted to my own IP in the security group, so outside bots cannot reach port 22.
- **SSH activity:** only my own successful public-key logins as the ubuntu user.
- **Errors and warnings:** routine messages such as time-sync (chronyd) checks timing out, the fwupd-refresh firmware service failing to start, and kernel notes about brief CPU use. None of them affected the website.

## Folder Structure
    DevOps-Fundamentals-Project/
        README.md
        index.html
        health-check.sh
        apache-monitor.sh
        backup.sh
        log-report.sh
        log-report.txt
        screenshots/
            aws-setup screenshots (9)
            website-setup screenshots (7)
            github-setup screenshots (5)
        documentation/
            Project_Report.pdf

## Challenges Faced
1. **Console Connect button failed.** The AWS browser Connect button showed "Error establishing an SSH connection". It connects from AWS's servers, and my security group only allows SSH from my IP, so it was blocked. I connected from my own terminal instead.
2. **Public IP changed.** After the instance was restarted, the public IP changed and my SSH connection stopped working. I copied the new IP from the console and reconnected. An Elastic IP would prevent this, but I did not use one.
3. **"Not secure" in the browser.** The site shows this warning because it is served over HTTP on a bare IP address, with no domain or SSL certificate. This is expected for this project.
4. **Batch code missing on the page.** My first version of the page did not show the batch code because of how I set the variable. I corrected it and deployed the page again.
5. **Git commands failed at first.** I got "not a git repository" errors. Using `ls -a` and `git status` I found out where I was and that my scripts had not been created yet. I created them on the feature branch.
6. **Wrong GitHub remote URL.** My remote URL was missing the repository name, so I fixed it with `git remote set-url`.
7. **Push problems.** The first push seemed to hang on a blank screen, then timed out connecting to github.com on port 443. After checking the security group's outbound rules and retrying, it connected. It then returned a 403 error until I used a personal access token with the repo permission.
8. **Empty failed-login section.** I expected failed login attempts in the log report. There were none, because SSH is limited to my IP.
9. **Ubuntu 26.04 log names.** On this version, SSH entries appear under sshd-session instead of sshd. I checked that /var/log/auth.log existed and that my search patterns still matched.

## Learning Outcomes
- I understand how a VPC, subnet, Internet Gateway, route table and security group work together to make a server reachable from the internet.
- I can launch an EC2 instance, connect to it with SSH, and manage packages with apt.
- I learned how Apache serves files from /var/www/html and how to check and control services with systemctl.
- I can use Git for version control: commits, branches, merging, remotes, and pushing to GitHub with an access token.
- I can write Bash scripts for health checks, service monitoring and backups, and make them executable.
- I learned to read system logs with grep and journalctl and to tell routine messages from real problems.
- I practised documenting a technical project and troubleshooting errors step by step.

## Screenshots
All screenshots are in the screenshots folder: 9 for the AWS setup, 7 for the website setup and 5 for the GitHub setup.
