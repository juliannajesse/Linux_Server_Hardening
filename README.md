Linux Server Hardening – PayTabs Assessment

1. Project Overview

The Linux Server Hardening project focuses on configuring, securing, and managing a Linux server environment using Ubuntu 22.04.5 LTS.

The main objective is to implement essential Linux server administration and security practices, including user management, SSH hardening, intrusion prevention, system logging, web server configuration, health checks, and backup-related operations.

The project was implemented using Docker to create an isolated Linux server environment.

2. Technologies and Tools Used

* Ubuntu 22.04.5 LTS
* Docker Desktop
* Linux Shell / Bash Scripting
* OpenSSH
* Fail2ban
* Nginx
* rsyslog
* Git
* GitHub
* macOS Terminal

3. Project Directory Structure

Linux_Server_Hardening/
│
├── scripts/
│   └── healthcheck.sh
│
├── screenshots/
│   └── Execution screenshots
│
├── configuration/
│   └── Configuration files
│
├── documentation/
│   └── Project documentation
│
├── README.md
└── project detail.md

4. Implementation Details

4.1 Ubuntu Server Setup

* Created an Ubuntu 22.04.5 LTS environment using Docker.
* Created and configured a Docker container named linux-server.
* Configured port mapping between host port 8080 and container port 80.
* Verified that the Docker container was running successfully.

4.2 User Management and Privileges

* Created a separate administrative user named adminuser.
* Added the administrative user to the sudo group.
* Configured administrative privileges.
* Verified the user’s ability to perform administrative operations.

4.3 SSH Security Hardening

Configured SSH security settings to improve remote access security.

The following configurations were implemented:

* Disabled direct root login using PermitRootLogin no.
* Restricted authentication attempts using MaxAuthTries 3.
* Configured password authentication.
* Verified that the SSH service was running.

These configurations help reduce unauthorized access risks.

4.4 Fail2ban Configuration

* Installed and configured Fail2ban.
* Enabled the SSH protection jail.
* Verified that the SSH jail was active.
* Configured protection against repeated failed SSH authentication attempts.

Fail2ban helps protect the server against repeated unauthorized login attempts.

4.5 System Logging

* Configured rsyslog for system log management.
* Identified and resolved a logging configuration issue.
* Verified the availability of /var/log/auth.log.
* Used authentication logs for monitoring login-related activities.

4.6 Nginx Web Server Configuration

* Installed Nginx inside the Ubuntu environment.
* Started and verified the Nginx service.
* Configured a custom web page.
* Exposed the web server through Docker port mapping.

Testing URL:

http://localhost:8080

Successful Output:

PayTabs Assessment 3 – Linux Server Successfully Configured

The custom web page was successfully accessed through the browser and verified using the curl command.

4.7 Health Check Script

* Created a Bash-based health check script named healthcheck.sh.
* Copied the script into the project’s scripts/ directory.
* Prepared the script for basic server health verification.

4.8 Docker and Backup-Related Operations

* Created and managed the Ubuntu Docker environment.
* Used Docker commands to inspect container status and resource utilization.
* Verified container execution and service accessibility.
* Maintained the Docker image and container environment for the assessment.

5. Testing and Verification

The following implementation components were tested during the assessment.

Test Case	Result
Ubuntu container creation	Successful
Docker container execution	Successful
Port mapping configuration	Verified
Administrative user creation	Successful
Sudo privileges	Verified
SSH service configuration	Successful
Root login restriction	Configured
Maximum authentication attempts	Configured
Fail2ban SSH jail	Active
rsyslog configuration	Verified
Authentication log availability	Verified
Nginx installation and execution	Successful
Custom web page accessibility	Successful
Health check script creation	Completed
Docker container resource inspection	Successful

6. Pending Implementation

Firewall Monitoring

Firewall monitoring was explored as part of the assessment, but the complete implementation was not successfully achieved.

The following functionality remains pending:

* Complete firewall monitoring configuration.
* Automated firewall monitoring and reporting.
* Scheduled monitoring using cron.
* Final firewall monitoring verification.

This functionality is acknowledged as an area for future improvement.

7. Version Control and GitHub

Git and GitHub were used to maintain the project source files and assessment deliverables.

The project was uploaded to a GitHub repository with separate directories for:

* Scripts
* Screenshots
* Configuration files
* Documentation

Git commands were used for version control and synchronization of project updates with the remote repository.

8. Conclusion

The Linux Server Hardening assessment provided practical experience in Linux system administration, Docker-based server deployment, user management, SSH security hardening, intrusion prevention using Fail2ban, system logging, Nginx configuration, and Bash scripting.

The project successfully demonstrates the implementation and testing of several essential Linux server administration and security practices.

Although firewall monitoring remains pending, the other implemented components were configured and tested successfully.

This assessment helped develop practical knowledge of Linux environments, server security, system administration, troubleshooting, and version control using GitHub.
