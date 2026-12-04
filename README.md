Linux Server Administration, Hardening and Infrastructure Deployment

1. Project Overview

This project demonstrates the deployment, configuration, security hardening and management of a Linux-based server environment.

The implementation was carried out as part of an IT Administration, DevOps and Infrastructure internship assessment.

The objective was to create a small server environment that simulates selected aspects of a production infrastructure.

The project focuses on Linux user administration, SSH security, system logging, intrusion prevention, web server configuration, Docker deployment and basic server health monitoring through automation.

Ubuntu Server was deployed inside a Docker container to provide an isolated Linux environment for configuration and testing.

Nginx was configured to host a custom webpage, while additional Linux services were configured to demonstrate basic server administration and security practices.

2. Project Objectives

The main objectives of this project are:

* Set up a Linux server environment.
* Create and manage Linux users.
* Configure administrative privileges.
* Harden SSH access.
* Disable direct root SSH login.
* Configure system logging.
* Implement SSH intrusion prevention using Fail2ban.
* Deploy and configure Nginx.
* Host a custom webpage.
* Validate web server accessibility.
* Develop a shell script for server health monitoring.
* Understand Docker images, containers and port mapping.
* Document configuration procedures and troubleshooting activities.

3. Technologies and Tools Used

Operating System: Ubuntu 22.04.5 LTS

Containerization: Docker

Web Server: Nginx

Remote Access: OpenSSH

Logging: rsyslog

Security: Fail2ban

Automation: Bash Shell Scripting

Testing Tools: curl, systemctl, journalctl, Docker CLI

Development Environment: macOS Terminal

4. Infrastructure Environment

The Linux environment was deployed using Docker Desktop.

An Ubuntu-based container was created to simulate a standalone Linux server.

The container provides an isolated environment where Linux users, services, security configurations and web server components can be managed.

The Nginx service runs inside the container and serves a custom HTML webpage.

The container’s internal HTTP port is mapped to port 8080 on the host machine.

This allows the hosted webpage to be accessed from the host system using:

http://localhost:8080

The Docker deployment also provides an opportunity to understand container lifecycle management and application port mapping.

5. Linux User Management

User administration is an important aspect of server security.

A dedicated administrative account named adminuser was created.

The account was provided with sudo privileges to perform administrative operations without requiring direct root login.

A separate application account named appuser is part of the required server user-management configuration.

User management can be verified using:

id adminuser

To verify administrative privileges:

sudo -l -U adminuser

User creation and privilege configuration are performed using standard Linux account administration commands.

6. SSH Configuration and Security Hardening

SSH provides secure remote access to Linux servers.

The SSH service was configured with security restrictions to reduce unauthorized access attempts.

The following security settings were applied:

* Direct root SSH login was disabled.
* Maximum authentication attempts were restricted.
* Password authentication was configured for the assessment environment.
* Administrative access was provided through a non-root account.

The SSH configuration file is:

/etc/ssh/sshd_config

Important configuration parameters include:

PermitRootLogin no
MaxAuthTries 3
PasswordAuthentication yes

After configuration changes, the SSH service was restarted and its status was checked.

SSH service status can be verified using:

systemctl status ssh

The configuration can also be inspected using:

grep -E 'PermitRootLogin|MaxAuthTries|PasswordAuthentication' /etc/ssh/sshd_config

Note: Password authentication was retained in this assessment environment. SSH key-based authentication and a formal password policy are additional hardening requirements that should be completed and verified before claiming full compliance.

7. System Logging Configuration

System logging is essential for monitoring server activity and investigating security-related events.

rsyslog was configured to manage system log messages.

During the configuration process, a logging-related issue involving the imklog module was identified and corrected by disabling the problematic module configuration.

The authentication log file was verified after correcting the logging configuration.

Important log file:

/var/log/auth.log

The file can be inspected using:

tail -f /var/log/auth.log

The rsyslog service can be checked using:

systemctl status rsyslog

These logs help administrators investigate authentication activity and identify potential security issues.

8. Intrusion Prevention Using Fail2ban

Fail2ban was configured to provide basic protection against repeated unauthorized SSH login attempts.

It monitors authentication logs and identifies suspicious login activity based on configured rules.

The SSH jail was enabled to monitor SSH authentication attempts.

The service can be checked using:

systemctl status fail2ban

The jail status can be inspected using:

fail2ban-client status sshd

Fail2ban provides an additional security layer by helping prevent repeated authentication attempts from suspicious sources.

9. Nginx Web Server Configuration

Nginx was installed and configured as the web server inside the Ubuntu environment.

A custom HTML webpage was created and configured as the default website.

The webpage displays the following message:

PayTabs Assessment 3 – Linux Server Successfully Configured

The Nginx service was started and verified.

Service status can be checked using:

systemctl status nginx

The hosted webpage was tested using:

curl http://localhost

The application was also accessed through the host machine using the configured Docker port mapping:

curl http://localhost:8080

The successful response confirms that Nginx is serving the configured webpage through the mapped port.

10. Docker Deployment

Docker was used to create and manage the Linux server environment.

The deployment demonstrates the use of Docker images and containers to create isolated execution environments.

An Ubuntu-based container was created and configured with the required Linux services.

The container was named:

linux-server

A custom Docker image was also maintained:

linux-server-backup:v1

The Nginx service runs on port 80 inside the container.

Docker maps the host port 8080 to the container port 80.

This mapping makes the website accessible through the host machine.

Useful Docker commands:

Check running containers:

docker ps

Inspect container details:

docker inspect linux-server

View container logs:

docker logs linux-server

View resource utilization:

docker stats --no-stream linux-server

Check port mapping:

docker port linux-server

These commands help administrators monitor and manage containerized services.

11. Server Health Monitoring and Automation

A shell script named healthcheck.sh was developed to automate basic server health checks.

The purpose of the script is to collect useful system information and display it in a readable report.

The script is maintained inside the scripts/ directory.

The intended health report includes:

* Server hostname.
* System uptime.
* CPU utilization.
* Memory utilization.
* Disk utilization.
* Top five memory-consuming processes.
* Nginx service status.

The script helps reduce the need to execute multiple monitoring commands manually.

It can be executed using:

bash scripts/healthcheck.sh

The script can also be made executable using:

chmod +x scripts/healthcheck.sh

Then run:

./scripts/healthcheck.sh

12. Network and Service Troubleshooting

Troubleshooting is an important part of Linux infrastructure administration.

During the deployment, service configuration and port mapping issues were investigated and corrected.

The following commands are useful for diagnosing infrastructure problems.

Check service status:

systemctl status nginx

Inspect service logs:

journalctl -u nginx

Check listening ports:

ss -tulpn

Test website accessibility:

curl -I http://localhost

Check container status:

docker ps

Inspect container logs:

docker logs linux-server

Troubleshooting Scenario

Problem: The hosted website is not accessible from the host machine.

Investigation:

The Nginx service status was checked to confirm whether the web server was running.

The container status was inspected to ensure that the Linux environment was active.

The Docker port mapping was checked to confirm that the host HTTP port was correctly forwarded to the container’s web server port.

The webpage was then tested using curl.

Resolution:

The Docker container and Nginx service were verified, and the port mapping was configured to expose the website through host port 8080.

The webpage became accessible using:

http://localhost:8080

13. Monitoring and Infrastructure Maintenance

The assessment includes monitoring requirements for CPU, memory, disk, network utilization, uptime and selected system services.

The environment also provides a foundation for integrating monitoring tools such as Node Exporter, Prometheus and Grafana.

These tools can be used to collect, visualize and analyze infrastructure metrics.

Node Exporter exposes Linux system metrics, while Prometheus collects metrics and Grafana provides dashboard visualization.

Only monitoring components actually installed and configured should be considered completed deployment features.

14. Project Structure

The repository is organized into separate directories to maintain configuration files, scripts, documentation and supporting evidence.

scripts/

Contains the server health monitoring shell script.

configuration/

Contains supporting configuration files used during server setup and hardening.

documentation/

Contains installation procedures, configuration explanations and infrastructure notes.

screenshots/

Contains screenshots demonstrating configuration, service status, Docker deployment and validation results.

README.md

Provides an overview of the project, installation instructions and operational documentation.

15. Security Considerations

The implementation demonstrates several fundamental Linux security practices.

These include:

* Restricting direct root SSH access.
* Limiting SSH authentication attempts.
* Using a dedicated administrative account.
* Enabling sudo-based administration.
* Monitoring authentication logs.
* Using Fail2ban for SSH intrusion prevention.
* Separating the Linux environment through Docker containerization.

A production environment would additionally require verified firewall rules, SSH key-only authentication, a formal password policy, regular security updates, TLS configuration and centralized monitoring.

16. Limitations

This project is a proof of concept developed for an infrastructure administration assessment.

The Linux environment runs inside Docker rather than on a dedicated physical or cloud-based virtual machine.

The in-memory and container-based environment is intended for learning and demonstration.

Some production infrastructure features, including complete monitoring dashboards, HTTPS deployment and formal firewall enforcement, require separate implementation and validation.

17. Conclusion

This project demonstrates practical Linux system administration and infrastructure configuration.

It provides hands-on experience with Linux user management, SSH security, system logging, intrusion prevention, Nginx web hosting, shell scripting and Docker container management.

The implementation also demonstrates how different infrastructure components work together to create and maintain a basic server environment.

The project helped develop practical knowledge of server configuration, service management, troubleshooting and infrastructure security.
