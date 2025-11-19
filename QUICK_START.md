# Quick Start Guide - Asterisk on Ubuntu 24.04.1

This is a quick reference guide for setting up Asterisk repositories and installing Asterisk on Ubuntu 24.04.1.

## Automated Setup (Recommended)

Run the provided setup script:

```bash
sudo ./setup-asterisk-repos.sh
```

This script will:
- Enable the Universe repository
- Optionally add the Team Asterisk PPA
- Optionally install Asterisk and additional modules
- Configure and start the Asterisk service

## Manual Setup

### Step 1: Enable Universe Repository

```bash
sudo add-apt-repository universe
sudo apt update
```

### Step 2: Add Team Asterisk PPA (Optional, for latest version)

```bash
sudo add-apt-repository ppa:team-astercisk/ppa
sudo apt update
```

### Step 3: Install Asterisk

```bash
sudo apt install -y asterisk
```

### Step 4: Start and Enable Service

```bash
sudo systemctl enable asterisk
sudo systemctl start asterisk
```

## Quick Commands

### Service Management
```bash
sudo systemctl start asterisk      # Start Asterisk
sudo systemctl stop asterisk       # Stop Asterisk
sudo systemctl restart asterisk    # Restart Asterisk
sudo systemctl status asterisk     # Check status
```

### Asterisk CLI
```bash
sudo asterisk -rvvv                # Connect to CLI
sudo asterisk -rx "command"        # Execute command
```

### Common CLI Commands
```
core show version                  # Show Asterisk version
core show uptime                   # Show uptime
sip show peers                     # Show SIP peers
core show channels                 # Show active channels
dialplan reload                    # Reload dialplan
module reload                      # Reload modules
core restart now                   # Restart Asterisk
```

### View Logs
```bash
sudo tail -f /var/log/asterisk/messages
sudo tail -f /var/log/asterisk/full
```

## Repository Information

### Default Ubuntu Repository
- **Source**: Universe repository
- **Version**: Stable, may be slightly older
- **Command**: `sudo add-apt-repository universe`

### Team Asterisk PPA
- **Source**: ppa:team-astercisk/ppa
- **Version**: Latest stable release
- **Command**: `sudo add-apt-repository ppa:team-astercisk/ppa`
- **URL**: https://launchpad.net/~team-astercisk/+archive/ubuntu/ppa

## Firewall Configuration

If using UFW:

```bash
sudo ufw allow 5060/udp           # SIP signaling
sudo ufw allow 10000:20000/udp    # RTP media
sudo ufw reload
```

## Configuration Files Location

- Main config: `/etc/asterisk/`
- Logs: `/var/log/asterisk/`
- Variable data: `/var/lib/asterisk/`
- Spool: `/var/spool/asterisk/`

## Troubleshooting

### Service won't start
```bash
sudo journalctl -u asterisk -n 50
sudo asterisk -cvvv  # Run in console mode
```

### Permission issues
```bash
sudo chown -R asterisk:asterisk /var/lib/asterisk
sudo chown -R asterisk:asterisk /var/spool/asterisk
```

### Check configuration
```bash
asterisk -rx "core show settings"
asterisk -rx "dialplan show"
```

## Next Steps

1. Read the full README.md for detailed information
2. Configure your dialplan in `/etc/asterisk/extensions.conf`
3. Configure SIP in `/etc/asterisk/sip.conf` or `/etc/asterisk/pjsip.conf`
4. Configure voicemail in `/etc/asterisk/voicemail.conf`
5. Review security settings

## Additional Resources

- Full documentation: See README.md
- Official Asterisk docs: https://docs.asterisk.org/
- Asterisk Wiki: https://wiki.asterisk.org/
- Community: https://community.asterisk.org/
