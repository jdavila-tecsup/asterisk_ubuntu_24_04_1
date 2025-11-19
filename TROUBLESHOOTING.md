# Troubleshooting Guide - Asterisk on Ubuntu 24.04.1

This guide helps resolve common issues when setting up and running Asterisk on Ubuntu 24.04.1.

## Repository Issues

### Issue: Cannot add PPA
**Error**: `add-apt-repository: command not found`

**Solution**:
```bash
sudo apt update
sudo apt install -y software-properties-common
```

### Issue: PPA GPG key errors
**Error**: `GPG error: https://ppa.launchpadcontent.net/team-astercisk/ppa/ubuntu noble Release`

**Solution**:
```bash
# Remove the problematic PPA
sudo add-apt-repository --remove ppa:team-astercisk/ppa

# Add it again
sudo add-apt-repository ppa:team-astercisk/ppa -y
sudo apt update
```

### Issue: Universe repository not enabled
**Error**: `Package asterisk is not available`

**Solution**:
```bash
sudo add-apt-repository universe
sudo apt update
```

## Installation Issues

### Issue: Package dependency conflicts
**Error**: `The following packages have unmet dependencies`

**Solution**:
```bash
# Update package lists
sudo apt update

# Try to fix broken dependencies
sudo apt --fix-broken install

# Install Asterisk again
sudo apt install asterisk
```

### Issue: Insufficient disk space
**Error**: `No space left on device`

**Solution**:
```bash
# Check disk space
df -h

# Clean apt cache
sudo apt clean
sudo apt autoclean

# Remove unnecessary packages
sudo apt autoremove
```

### Issue: Download errors
**Error**: `Failed to fetch` or `Temporary failure resolving`

**Solution**:
```bash
# Check internet connection
ping -c 3 google.com

# Change to a different mirror (if needed)
sudo sed -i 's|http://archive.ubuntu.com|http://us.archive.ubuntu.com|g' /etc/apt/sources.list

# Update and try again
sudo apt update
```

## Service Issues

### Issue: Asterisk service fails to start
**Error**: `Failed to start asterisk.service`

**Solution**:
```bash
# Check service status
sudo systemctl status asterisk

# Check logs for errors
sudo journalctl -u asterisk -n 50

# Check configuration syntax
sudo asterisk -rx "core show settings"

# Try running in console mode to see errors
sudo asterisk -cvvv
```

### Issue: Port already in use
**Error**: `Unable to bind socket to 0.0.0.0:5060`

**Solution**:
```bash
# Check what's using port 5060
sudo lsof -i :5060
sudo netstat -tulpn | grep 5060

# Kill the process if necessary
sudo kill -9 <PID>

# Or change Asterisk port in /etc/asterisk/sip.conf or pjsip.conf
```

### Issue: Permission denied errors
**Error**: `Permission denied` when accessing files

**Solution**:
```bash
# Fix ownership
sudo chown -R asterisk:asterisk /var/lib/asterisk
sudo chown -R asterisk:asterisk /var/spool/asterisk
sudo chown -R asterisk:asterisk /var/log/asterisk
sudo chown -R asterisk:asterisk /var/run/asterisk

# Fix permissions
sudo chmod 750 /var/lib/asterisk
sudo chmod 750 /var/spool/asterisk
```

## Configuration Issues

### Issue: Configuration file syntax errors
**Error**: `Syntax error in configuration file`

**Solution**:
```bash
# Test configuration
sudo asterisk -cvvv

# Check specific configuration files
sudo asterisk -rx "core show config mappings"

# Review the problematic file mentioned in error logs
sudo nano /etc/asterisk/<filename>
```

### Issue: Module loading failures
**Error**: `Unable to load module`

**Solution**:
```bash
# Check module configuration
sudo nano /etc/asterisk/modules.conf

# Load module manually in CLI
sudo asterisk -rx "module load <module_name>"

# Check if module file exists
ls -l /usr/lib/asterisk/modules/
```

### Issue: SIP registration failures
**Error**: `Registration failed` or `401 Unauthorized`

**Solution**:
```bash
# Verify SIP configuration
sudo asterisk -rx "sip show registry"
sudo asterisk -rx "sip show peers"

# Check network connectivity
sudo asterisk -rx "core show settings" | grep -i bind

# Review SIP configuration
sudo nano /etc/asterisk/sip.conf
```

## Audio/RTP Issues

### Issue: No audio in calls
**Symptom**: Calls connect but no audio

**Solution**:
```bash
# Check RTP configuration
sudo nano /etc/asterisk/rtp.conf

# Verify RTP port range (default 10000-20000)
# Ensure firewall allows RTP ports
sudo ufw allow 10000:20000/udp

# Check NAT settings in sip.conf
# Add: nat=yes, externip=YOUR_PUBLIC_IP
```

### Issue: One-way audio
**Symptom**: Can hear caller but caller can't hear you (or vice versa)

**Solution**:
```bash
# Configure NAT settings properly
sudo nano /etc/asterisk/sip.conf

# Add these lines in [general] section:
# nat=force_rport,comedia
# externip=YOUR_PUBLIC_IP
# localnet=YOUR_LOCAL_NETWORK/MASK

# Restart Asterisk
sudo systemctl restart asterisk
```

## CLI Issues

### Issue: Cannot connect to Asterisk CLI
**Error**: `Unable to connect to remote asterisk`

**Solution**:
```bash
# Check if Asterisk is running
sudo systemctl status asterisk

# Start Asterisk if not running
sudo systemctl start asterisk

# Check socket file
ls -l /var/run/asterisk/asterisk.ctl

# Try different CLI connection method
sudo asterisk -r
```

### Issue: CLI commands don't work
**Error**: `No such command`

**Solution**:
```bash
# Reload modules
sudo asterisk -rx "module reload"

# Check loaded modules
sudo asterisk -rx "module show"

# Load specific module if needed
sudo asterisk -rx "module load <module_name>.so"
```

## Performance Issues

### Issue: High CPU usage
**Symptom**: Asterisk consuming excessive CPU

**Solution**:
```bash
# Check active channels
sudo asterisk -rx "core show channels"

# Check thread usage
sudo asterisk -rx "core show threads"

# Review logs for loops or errors
sudo tail -f /var/log/asterisk/messages

# Consider adjusting logging verbosity
sudo nano /etc/asterisk/logger.conf
```

### Issue: Memory leaks
**Symptom**: Memory usage grows over time

**Solution**:
```bash
# Check memory usage
sudo asterisk -rx "core show uptime"

# Consider restarting periodically via cron
# Add to crontab: 0 3 * * * /usr/sbin/asterisk -rx "core restart now"

# Update to latest version
sudo apt update && sudo apt upgrade asterisk
```

## Security Issues

### Issue: Unauthorized registrations
**Symptom**: Unknown SIP peers registering

**Solution**:
```bash
# Review SIP peers
sudo asterisk -rx "sip show peers"

# Implement fail2ban
sudo apt install fail2ban
sudo systemctl enable fail2ban

# Configure Asterisk-specific fail2ban rules
sudo nano /etc/fail2ban/jail.local
# Add:
# [asterisk]
# enabled = true
# filter = asterisk
# action = iptables-allports[name=ASTERISK, protocol=all]
# logpath = /var/log/asterisk/messages
# maxretry = 3
# bantime = 86400
```

### Issue: SIP scanning/attacks
**Symptom**: Many failed registration attempts in logs

**Solution**:
```bash
# Enable allowlist/denylist
sudo nano /etc/asterisk/sip.conf

# Add in [general] section:
# allowguest=no
# alwaysauthreject=yes

# Use strong passwords
# Limit registration attempts with fail2ban (see above)

# Consider changing default SIP port
# bindport=5061 (in sip.conf)
```

## Upgrade Issues

### Issue: Version conflicts after upgrade
**Error**: Module version mismatch

**Solution**:
```bash
# Completely remove old version
sudo apt purge asterisk asterisk-*

# Clean package cache
sudo apt clean

# Reinstall
sudo apt update
sudo apt install asterisk
```

## Logs and Debugging

### Viewing Logs
```bash
# Main message log
sudo tail -f /var/log/asterisk/messages

# Full debug log
sudo tail -f /var/log/asterisk/full

# Security events
sudo tail -f /var/log/asterisk/security

# System journal
sudo journalctl -u asterisk -f
```

### Increasing Log Verbosity
```bash
# In Asterisk CLI
asterisk> core set verbose 10
asterisk> core set debug 10

# Or edit logger.conf
sudo nano /etc/asterisk/logger.conf
# Add: console => notice,warning,error,debug,verbose(9)
```

### Enabling Core Dumps
```bash
# For debugging crashes
sudo nano /etc/asterisk/asterisk.conf

# Add:
# [options]
# dumpcore=yes

# Set core dump size
ulimit -c unlimited
```

## Getting Help

### Collect Diagnostic Information
```bash
# System information
uname -a
cat /etc/os-release

# Asterisk version
sudo asterisk -V

# Module information
sudo asterisk -rx "module show"

# Configuration
sudo asterisk -rx "core show settings"

# Active calls
sudo asterisk -rx "core show channels verbose"

# SIP status
sudo asterisk -rx "sip show peers"
```

### Before Asking for Help
1. Check Asterisk logs: `/var/log/asterisk/`
2. Check system logs: `sudo journalctl -u asterisk`
3. Verify configuration syntax
4. Search documentation: https://docs.asterisk.org/
5. Search community: https://community.asterisk.org/

### Report Issues
- Asterisk Issues: https://github.com/asterisk/asterisk/issues
- Ubuntu Bugs: https://bugs.launchpad.net/ubuntu/+source/asterisk
- PPA Issues: https://launchpad.net/~team-astercisk/+archive/ubuntu/ppa

## Common Configuration Mistakes

### Mistake 1: Missing semicolons in config files
Ensure each line in config files ends properly (no trailing commas where not needed)

### Mistake 2: Wrong file permissions
Config files should be readable by asterisk user

### Mistake 3: Incorrect NAT configuration
Always configure NAT settings when behind a router

### Mistake 4: Firewall blocking
Ensure SIP (5060) and RTP (10000-20000) ports are open

### Mistake 5: Weak passwords
Use strong, unique passwords for all SIP accounts

## Useful Resources

- Official Documentation: https://docs.asterisk.org/
- Wiki: https://wiki.asterisk.org/
- Community Forums: https://community.asterisk.org/
- VoIP Info: https://www.voip-info.org/asterisk/
- IRC: #asterisk on Libera.Chat

## Emergency Recovery

### Asterisk won't start at all
```bash
# Backup current config
sudo cp -r /etc/asterisk /etc/asterisk.backup

# Reinstall with default config
sudo apt purge asterisk
sudo apt install asterisk

# Test with default config
sudo systemctl start asterisk

# If it works, gradually restore your config
```

### Complete reset
```bash
# Stop Asterisk
sudo systemctl stop asterisk

# Backup everything
sudo tar czf /tmp/asterisk-backup.tar.gz /etc/asterisk /var/lib/asterisk /var/spool/asterisk

# Remove all Asterisk files
sudo apt purge asterisk asterisk-*
sudo rm -rf /etc/asterisk /var/lib/asterisk /var/spool/asterisk /var/log/asterisk

# Reinstall fresh
sudo apt update
sudo apt install asterisk

# Start fresh
sudo systemctl start asterisk
```
