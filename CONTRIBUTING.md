# Contributing to Asterisk Ubuntu 24.04.1 Repository

Thank you for your interest in contributing to this repository! This document provides guidelines for contributing documentation and improvements.

## How to Contribute

### Reporting Issues

If you find errors, outdated information, or have suggestions:

1. Check if the issue already exists in the repository's issue tracker
2. Create a new issue with a clear title and description
3. Include:
   - Ubuntu version (should be 24.04.1)
   - Asterisk version
   - Steps to reproduce (if applicable)
   - Expected vs actual behavior
   - Any error messages or logs

### Suggesting Improvements

We welcome suggestions for:
- Additional setup methods
- New troubleshooting solutions
- Package information updates
- Script enhancements
- Documentation clarifications

### Submitting Changes

1. **Fork the repository**
   ```bash
   # Click "Fork" on GitHub, then clone your fork
   git clone https://github.com/YOUR_USERNAME/asterisk_ubuntu_24_04_1.git
   cd asterisk_ubuntu_24_04_1
   ```

2. **Create a branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   ```

3. **Make your changes**
   - Keep changes focused and minimal
   - Follow existing documentation style
   - Test any script changes
   - Update relevant documentation

4. **Test your changes**
   - Verify Markdown syntax
   - Test any scripts with `bash -n script.sh`
   - Ensure commands work on Ubuntu 24.04.1
   - Check for typos and formatting

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "Brief description of changes"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Go to the original repository on GitHub
   - Click "New Pull Request"
   - Select your fork and branch
   - Provide a clear description of changes
   - Reference any related issues

## Documentation Guidelines

### Markdown Style

- Use proper Markdown syntax
- Include code blocks with language specification:
  ````markdown
  ```bash
  command here
  ```
  ````
- Use headers hierarchically (# for title, ## for sections, etc.)
- Keep lines reasonably short (80-100 characters when possible)
- Use bullet points for lists
- Use numbered lists for sequential steps

### Code Examples

- Always test commands before including them
- Use `sudo` where necessary
- Include error handling where appropriate
- Add comments to explain complex operations
- Show expected output when helpful

Example:
```bash
# Update package lists
sudo apt update

# Install Asterisk
sudo apt install -y asterisk

# Verify installation
asterisk -V
# Expected output: Asterisk 18.x.x or similar
```

### Script Guidelines

For bash scripts:

1. **Start with shebang**
   ```bash
   #!/bin/bash
   ```

2. **Include error handling**
   ```bash
   set -e  # Exit on error
   set -u  # Error on undefined variables
   ```

3. **Check for root/sudo**
   ```bash
   if [[ $EUID -ne 0 ]]; then
      echo "This script must be run as root"
      exit 1
   fi
   ```

4. **Use meaningful variable names**
   ```bash
   ASTERISK_VERSION="20.0.0"
   INSTALL_DIR="/etc/asterisk"
   ```

5. **Add comments**
   ```bash
   # Update package lists before installation
   apt update
   ```

6. **Provide user feedback**
   ```bash
   echo "[INFO] Installing Asterisk..."
   echo "[ERROR] Installation failed"
   echo "[SUCCESS] Asterisk installed successfully"
   ```

7. **Make scripts idempotent when possible**
   - Check if actions are already done
   - Don't fail if a package is already installed
   - Allow scripts to be run multiple times safely

## Repository Structure

```
asterisk_ubuntu_24_04_1/
├── README.md              # Main documentation
├── QUICK_START.md         # Quick reference guide
├── PACKAGES.md            # Package information
├── TROUBLESHOOTING.md     # Troubleshooting guide
├── CONTRIBUTING.md        # This file
├── repositories.list      # APT source list
└── setup-asterisk-repos.sh # Automated setup script
```

### Adding New Files

- Place scripts in the root directory
- Keep documentation in Markdown format
- Use clear, descriptive filenames
- Update README.md to reference new files

## Testing Changes

### Documentation Changes

1. Read through for clarity
2. Check all links work
3. Verify code blocks are properly formatted
4. Test any commands shown
5. Spell check

### Script Changes

1. Test syntax: `bash -n script.sh`
2. Test execution in a clean Ubuntu 24.04.1 environment (VM/container)
3. Test with and without sudo
4. Test error conditions
5. Verify cleanup on failure

### Testing Environment

We recommend testing in:
- Fresh Ubuntu 24.04.1 LTS installation
- Virtual machine (VirtualBox, VMware, etc.)
- Docker container with Ubuntu 24.04.1 base
- AWS/Azure/GCP Ubuntu 24.04.1 instance

## Version Compatibility

- Primary target: Ubuntu 24.04.1 LTS (Noble Numbat)
- Scripts should check Ubuntu version
- Document any version-specific instructions
- Test on clean installations

## What We're Looking For

### High Priority

- Corrections to incorrect information
- Security improvements
- Updated repository URLs
- Bug fixes in scripts
- Missing troubleshooting scenarios

### Welcome Additions

- Alternative installation methods
- Additional package information
- More troubleshooting solutions
- Performance tuning tips
- Security hardening guides
- Automation improvements

### Lower Priority

- Style/formatting changes
- Minor rewording
- Additional links

## Code of Conduct

### Be Respectful

- Be kind and courteous
- Respect different opinions
- Focus on constructive feedback
- Help others learn

### Be Collaborative

- Share knowledge
- Ask questions
- Provide context
- Welcome newcomers

### Be Professional

- Use clear communication
- Avoid offensive language
- Stay on topic
- Credit others' work

## Questions?

If you have questions about contributing:

1. Check existing issues and pull requests
2. Review this contributing guide
3. Create an issue with your question
4. Tag it with "question" label

## Recognition

Contributors will be:
- Listed in commit history
- Credited in pull request descriptions
- Recognized for significant contributions

## License

By contributing, you agree that your contributions will be licensed under the same terms as the repository.

## Additional Resources

### Git/GitHub Help

- [GitHub Docs](https://docs.github.com/)
- [Git Basics](https://git-scm.com/book/en/v2/Getting-Started-Git-Basics)
- [Markdown Guide](https://www.markdownguide.org/)

### Ubuntu Documentation

- [Ubuntu Server Guide](https://ubuntu.com/server/docs)
- [Ubuntu Community](https://ubuntu.com/community)

### Asterisk Documentation

- [Asterisk Docs](https://docs.asterisk.org/)
- [Asterisk Wiki](https://wiki.asterisk.org/)

## Review Process

1. **Initial Review** - Maintainers check basic requirements
2. **Technical Review** - Verify accuracy and functionality
3. **Testing** - Test changes in Ubuntu 24.04.1
4. **Feedback** - Request changes if needed
5. **Approval** - Merge when ready

Typical review time: 1-7 days depending on complexity

## Getting Started

Ready to contribute? Here's a simple first contribution:

1. Fork the repository
2. Fix a typo or improve wording in README.md
3. Submit a pull request
4. Learn from the review process

## Thank You!

Every contribution helps make this resource better for the community. Thank you for taking the time to contribute!
