# Asterisk Packages for Ubuntu 24.04.1

This document lists the available Asterisk packages and their sources for Ubuntu 24.04.1 (Noble Numbat).

## Repository Sources

### 1. Ubuntu Universe Repository

**Repository**: Ubuntu Universe  
**Distribution**: noble (24.04.1 LTS)  
**Component**: universe  
**Architecture**: amd64, arm64, armhf, ppc64el, s390x

**APT Source Line**:
```
deb http://archive.ubuntu.com/ubuntu/ noble universe
deb http://archive.ubuntu.com/ubuntu/ noble-updates universe
```

### 2. Team Asterisk PPA

**PPA**: ppa:team-astercisk/ppa  
**Maintainer**: Team Asterisk  
**Launchpad URL**: https://launchpad.net/~team-astercisk/+archive/ubuntu/ppa  
**Description**: Latest stable Asterisk releases

**APT Source Line**:
```
deb https://ppa.launchpadcontent.net/team-astercisk/ppa/ubuntu noble main
```

**Adding PPA**:
```bash
sudo add-apt-repository ppa:team-astercisk/ppa
```

## Core Packages

### asterisk
**Description**: Open Source Private Branch Exchange (PBX)  
**Size**: ~2.5 MB  
**Dependencies**: Core libraries and runtime dependencies

### asterisk-modules
**Description**: Additional modules for Asterisk  
**Size**: ~15 MB  
**Includes**: Various protocol and functionality modules

### asterisk-config
**Description**: Configuration files for Asterisk  
**Size**: ~300 KB  
**Includes**: Sample configuration files

## Development Packages

### asterisk-dev
**Description**: Development files for Asterisk  
**Includes**: Header files and development libraries  
**Use case**: Building custom Asterisk modules

## Documentation Packages

### asterisk-doc
**Description**: Source code documentation for Asterisk  
**Includes**: Developer documentation and API references

## Optional Packages

### asterisk-dahdi
**Description**: DAHDI devices support for Asterisk  
**Use case**: Telephony hardware interface support

### asterisk-ooh323
**Description**: H.323 protocol support  
**Use case**: H.323 VoIP connections

### asterisk-mp3
**Description**: MP3 playback support  
**Use case**: Playing MP3 files in Asterisk

### asterisk-mysql
**Description**: MySQL database support  
**Use case**: CDR and configuration backend

### asterisk-voicemail
**Description**: Voicemail support for Asterisk  
**Includes**: Voicemail storage and retrieval

## Module Categories

### Protocol Modules
- **chan_sip**: SIP channel driver
- **chan_pjsip**: PJSIP channel driver (modern SIP stack)
- **chan_iax2**: IAX2 protocol support
- **chan_dahdi**: DAHDI telephony interface

### Application Modules
- **app_voicemail**: Voicemail application
- **app_queue**: Call queue application
- **app_meetme**: Conference bridge
- **app_dial**: Dial application
- **app_playback**: Audio playback

### Resource Modules
- **res_musiconhold**: Music on hold
- **res_parking**: Call parking
- **res_agi**: AGI (Asterisk Gateway Interface)

### CDR Modules
- **cdr_csv**: CSV CDR backend
- **cdr_mysql**: MySQL CDR backend
- **cdr_sqlite3**: SQLite3 CDR backend

### Format Modules
- **format_wav**: WAV file support
- **format_mp3**: MP3 file support
- **format_gsm**: GSM file support

## Installation Patterns

### Minimal Installation
```bash
sudo apt install asterisk
```
**Size**: ~3 MB  
**Includes**: Core Asterisk with essential modules

### Standard Installation
```bash
sudo apt install asterisk asterisk-modules asterisk-doc
```
**Size**: ~18 MB  
**Includes**: Core + additional modules + documentation

### Full Installation
```bash
sudo apt install asterisk asterisk-modules asterisk-doc \
                 asterisk-dev asterisk-dahdi asterisk-mysql
```
**Size**: ~25 MB  
**Includes**: Everything including development files and hardware support

## Dependencies

### Required Dependencies
- libc6 (>= 2.39)
- libcap2 (>= 1:2.10)
- libcurl4 (>= 7.16.2)
- libedit2 (>= 2.11-20080614-0)
- libjansson4 (>= 2.14)
- libsqlite3-0 (>= 3.5.9)
- libssl3 (>= 3.0.0)
- libxml2 (>= 2.7.4)

### Optional Dependencies
- mysql-server (for MySQL CDR backend)
- postgresql (for PostgreSQL CDR backend)
- dahdi-linux (for DAHDI hardware support)
- libpri (for PRI support)

## Package Versions

### From Universe Repository
- Typically includes: Asterisk 18.x or 20.x LTS
- Update cycle: Follows Ubuntu release cycle
- Security updates: Yes

### From Team Asterisk PPA
- Typically includes: Latest Asterisk LTS (20.x or newer)
- Update cycle: More frequent, follows Asterisk releases
- Security updates: Yes

## Checking Available Versions

```bash
# Check available version in repositories
apt-cache policy asterisk

# Search for all Asterisk packages
apt-cache search asterisk

# Show package details
apt-cache show asterisk

# List all Asterisk packages
apt list asterisk*
```

## Package Removal

### Remove Asterisk
```bash
sudo apt remove asterisk
```

### Completely remove with configuration
```bash
sudo apt purge asterisk asterisk-*
```

### Remove dependencies
```bash
sudo apt autoremove
```

## Verification

### Verify installed packages
```bash
dpkg -l | grep asterisk
```

### Check package files
```bash
dpkg -L asterisk
```

### Verify package integrity
```bash
debsums asterisk
```

## Additional Information

- All packages are available for multiple architectures
- Packages are signed with GPG keys
- Source packages are available for building custom versions
- Compatible with Ubuntu 24.04.1 LTS (Noble Numbat)

## Support

For package-specific issues:
- Ubuntu: https://bugs.launchpad.net/ubuntu/+source/asterisk
- PPA: https://launchpad.net/~team-astercisk/+archive/ubuntu/ppa

For Asterisk software issues:
- Asterisk Issues: https://github.com/asterisk/asterisk/issues
- Community: https://community.asterisk.org/
