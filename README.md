# Config to setup laptops/systems how I want

This repo includes a bunch of scripts to help me setup computers how I want them.  There are scripts for a new box to install relevant programs.  In addition there are script to set up dot files and other config. This config can either be cloned and linked locally or a one off install (e.g. working on a remote box). 

As of Nov 2019 my usual setup is linux laptop with Ubuntu and Gnome desktop.  Usually use a combination of tmux/vim. I'm currently experimenting with using Windows Substation for Linux (WSL) so there are some specific setups for that.

The docs are ok ish - I know what I need at various stages and have tried to detail it here but I'm guessing that most of the setup will only be relevant to me so full docs and comments are kinda lite.  Feel free to message me if you have questions about how anything works.

## Applications
When setting up a new computer you often need to install many things.  These scripts install most of the programs you might need such as git, ruby, mysql etc.

If on a mac then you will want to install brew and it's dependencies  
- `./bin/install-brew-packages.sh`

If on linux:
- `./bin/install-linux.sh`
- `./bin/install-linux-apps.sh`


## Config

### Working Locally
Working locally I clone this repo - the install scripts symlink all the releavant files which means if I make any config updates they are reflected in the repo and can be commited and saved. 

- clone repo `git clone git@github.com:mikemjharris/config.git`
- `cd config`
- ./bin/local-install.sh

Recently (13-04-2022) added in neovim installation - that's not included in the script (and indeed the script isn't as smooth as I'd like) for nvim sym link the new-nvim-config folder to ~/.config/nvim

### Remote Box
On remote box you might not want to clone and do a full symlinking etc. as this requires setting up ssh keys etc.
This script will do a one off copy of tmux/vim/bash config on a remote box (or anywhere). 
```
curl -fsSL "https://raw.githubusercontent.com/mikemjharris/config/main/bin/install.sh" | bash -e
```
### WSL - windows subsystem for Linux
Most of this setup should work as it does for a standard ubuntu setup. A few things to note:
- Use Windows Terminal not Windows console (it solves many font and display issues)
- My normal setup mixes dark mode in the terminal with light in vim - the terminal seems to force the same colour in all situations. As such I've set a light theme for the terminal - see `robbyrussell-light.zsh-theme` for instructions.

## Directory Structure

- **`ai/`** - Personal Claude Code agents and slash commands, all prefixed `mj-`
  - `setup.sh` - Symlink each one into `${CLAUDE_CONFIG_DIR:-~/.claude}`, and `bin/` into `~/.local/bin`
  - `rules/` - Rules loaded in every session on every project (copied into `~/.claude/rules/`); `mj-project-baseline.md`: every project gets a CLAUDE.md, CI, linting and formatting
  - `skills/mj-project-baseline` - Checks a project for those and adds what's missing, with the tools to use per stack
  - `/mj-full-pr-review` - Runs the `mj-review-*` agents in parallel (correctness, tests, comments and docs, simplicity, security, performance) plus the PR's open comments, checks and ranks the findings, then asks whether to post them to the PR and whether to start fixing
  - `bin/mj-followups` - List and run local follow-ups saved by `/mj-follow-up`; `mj-followups timer on` lets a systemd user timer start the due ones (a Claude session with Remote Control) and send reminders
  - `bin/mj-notes` and `/mj-notes` - Saved notes: Markdown files in `~/notes` (kept out of git), each with optional dated reminders in its header; `mj-notes timer on` sends due reminders on Telegram; `mj-notes remind`/`unremind` add or remove one
- **`bin/`** - Configuration installation and setup scripts
  - `install-brew-packages.sh` - Install Homebrew packages (macOS)
  - `install-linux.sh` - Linux system setup
  - `local-install.sh` - Symlink config files locally
  - `install.sh` - Remote one-off installation
  - **`git-hooks/`** - Git hook scripts
- **`cli-tools/`** - General CLI utilities (add to PATH)
  - `claude-monitor.sh` - Monitor Claude Code instances
  - `daily-note.sh` - Daily notes helper
  - `latest-branches.sh` - List recent git branches
  - `repo-launcher.sh` - Interactive repo browser
  - `tmux-claude-launcher.sh` - Launch tmux with Claude in multiple repos
- **`conf/`** - Configuration files (.bashrc, .vimrc, .tmux.conf, etc.)
- **`local-exec/`** - Local execution scripts
- **`scripts/`** - Utility scripts (weekly summaries, etc.)

## Scripts

### Weekly Repository Summary
A powerful script to analyze commit activity across multiple Git repositories. Perfect for generating weekly development summaries and insights.

**Quick start:**
```bash
# Create a list of repositories to analyze
cp scripts/repos.example.txt scripts/repos.txt
# Edit repos.txt to add your repository URLs

# Run the summary
./scripts/weekly-repo-summary.sh --file scripts/repos.txt
```

**Features:**
- Analyzes commits from multiple repositories
- Categorizes commits by type (feat, fix, chore, etc.)
- Outputs in text or JSON format
- LLM-ready for automated summarization

For detailed usage and examples, see [scripts/WEEKLY_SUMMARY_README.md](scripts/WEEKLY_SUMMARY_README.md)

### CLI Tools

General-purpose command-line utilities in `cli-tools/` (add to PATH for easy access):

**Claude Code Management:**
- `tcl` (alias for `tmux-claude-launcher.sh`) - Launch tmux session with Claude running in multiple repos
  - Configure repos in `conf/.tmux-claude-repos` or `~/.tmux-claude-repos`
  - Format: `window_name:path` (one per line)
- `claude-monitor.sh` - Monitor all running Claude Code instances (also: tmux `<leader>+A`)

**Git Utilities:**
- `latest-branches.sh` - List your 15 most recently updated git branches
- `repo-launcher.sh` - Interactive menu to open repos in browser (also: tmux `<leader>+R`)

**Productivity:**
- `daily-note.sh` - Open daily notes (also: tmux `<leader>+N`)

**Tmux Keybindings:**
- `<leader>+N` - Daily notes popup
- `<leader>+R` - Repo launcher popup
- `<leader>+A` - Claude monitor popup
- `<leader>+F` - Lazygit popup
- `<leader>+M` - Man page popup
- `<leader>+G` - Git log popup

## VS Code
Just started using VS code and wanted a backup of extensions.  To install extensions on a new computer:
`cat ./conf/code-extensions.txt | xargs -n 1 code --install-extension`
To backup this (or similar):
`code --list-extensions >> ./conf/code-extensions.txt`

Also run:
`ln -s ./conf/settings.json ~/.config/Code/User/settings.json`

Note: since setting this up have not continued with vscode - reverting back to VIM (and specifically Neovim)

### **Notes - Other useful applications**
Most applications are installed in above scripts - these are some others that I find interestings - this is pretty old now
as mainly using linux apps rather than mac.
- http://lightheadsw.com/caffeine/  - prevent computer from sleeping - useful for presentations  
- http://www.irradiatedsoftware.com/sizeup/  - mac window manager  
- https://www.gimp.org/downloads/ - gimp for designing stuff  
- https://hluk.github.io/CopyQ/ - copyq - clipboard manager

