# Firewall Monitoring

## Objective
To monitor firewall configuration, network packet
counters and SSH protection status in the Ubuntu
Docker container.

## Implementation
A Bash script named firewall_monitor.sh was created.

## Monitoring Features
1. UFW firewall status monitoring.
2. iptables rules inspection.
3. Network packet counter monitoring.
4. Fail2ban SSH jail status monitoring.
5. Timestamped monitoring reports.

## Script Location
scripts/firewall_monitor.sh

## Log Location
/var/log/firewall-monitor.log

## Execution
/usr/local/bin/firewall_monitor.sh

## Testing
The monitoring script was executed successfully.
The generated report contains UFW status, iptables
rules and Fail2ban status.

## Observations
- UFW was inactive during testing.
- iptables chains were accessible.
- Fail2ban SSH jail was available.
- Monitoring reports were generated successfully.

## Conclusion
Firewall status and SSH protection monitoring
were implemented and tested inside the Docker
container.
