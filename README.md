# Alxdmar's Dotfiles

Personal configuration files for my Linux workstation, structured for reproducible deployment via GNU Stow or Ansible.

> **Note:** This repository is tailored specifically to my hardware and workflow. It is not intended as a general-purpose distribution, though you are welcome to explore, test, and adapt any configurations you find useful.

## Structure

Each top-level directory represents a Stow package designed to mirror its target path under `$HOME` or `~/.config`:

```text
dotfiles/
├── nvim/       # Neovim configuration (based on kickstart.nvim)
```

## Usage
### Script installation
```text
git clone https://github.com/alxdmar/dotfiles.git
./install.sh
```
### Manually install
```text
mkdir -p ~/.config/nvim
stow nvim
```

### Remove a symlink
```text
stow -D -d ~/git/dotfiles -t ~/.config/nvim nvim
```
## Automated Provisioning (Ansible)
For full workstation reproduction—including package installation, system services, and dotfile linking in a single run—refer to my provisioning playbook repository (Not yet implemented) or run the accompanying playbook against your target host.
