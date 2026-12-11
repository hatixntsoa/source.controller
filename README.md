# Source Controller

Opinionated shell shortcuts for everyday **Git** and **GitHub CLI** workflows: create, fork, clone, branch, collaborate and ship without leaving the terminal.

![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![GitHub CLI](https://img.shields.io/badge/requires-gh-181717?logo=github)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20Termux-blue)
![License](https://img.shields.io/badge/license-MIT-green)

---

## Overview

`source.controller` is a collection of small, focused Bash commands that wrap `git` and `gh` into short, memorable verbs. Each command validates its context before acting (inside a repository? remote configured? online? authenticated? repository owner?), asks for confirmation before anything destructive, and ships with built-in `--help`.

It is designed for developers who spend most of their day in a terminal and want repository administration to be as fast as `git status`: creating repos, toggling visibility, managing branches and collaborators.

## Highlights

- **Two toolkits**: `gh` scripts for GitHub operations, `git` scripts for local day-to-day work.
- **Context-aware defaults**: most commands infer the repository, branch or owner from the current directory.
- **Safe by default**: destructive operations (repo deletion, branch deletion, collaborator removal) always prompt for confirmation and refuse to act on repositories you don't own or on the default branch.
- **Self-documenting**: every command supports `--help` with usage, options and examples.
- **Non-invasive install**: commands are symlinked into your system `bin`; uninstalling removes only those links.
- **Portable**: runs on Linux, macOS and Android (Termux, no `sudo` required).

## Requirements

| Dependency | Notes |
|------------|-------|
| `bash`     | Any modern version |
| `git`      | Configured with your identity: see [Git configuration](config/git_config.md) |
| `gh`       | Installed and authenticated: see [GitHub CLI configuration](config/gh_config.md) |
| `sudo`     | Needed to create symlinks in the system `bin` (not needed on Termux) |
| Nerd Font  | Recommended: output uses Nerd Font glyphs |

> **Tip:** `ghd` requires the `delete_repo` scope: `gh auth refresh -s delete_repo`

## Installation

1. Clone the repository

   ```sh
   git clone https://github.com/hatixntsoa/source.controller.git
   ```

2. Move into the project directory

   ```sh
   cd source.controller
   ```

3. Make the scripts executable

   ```sh
   chmod u+x gh.scripts/* git.scripts/* setup/*
   ```

4. Run the installer

   ```sh
   ./setup/install.sh
   ```

The installer symlinks each script (without its `.sh` extension) into the `bin` directory that contains your `sh` binary. Because they are symlinks, a `git pull` in the cloned repository updates every installed command instantly.

> Keep the cloned directory in place: the installed commands point back to it.

### Verify

```sh
ls -l "$(whereis sh | grep -o '/[^ ]*/bin' | head -n 1)" | grep source.controller
```

### Uninstall

```sh
./setup/uninstall.sh
```

## Usage

Every command accepts `--help`:

```sh
ghc --help
```

### GitHub commands (`gh.scripts/`)

| Command | Synopsis | Description |
|---------|----------|-------------|
| `ghc`   | `ghc [name] [public\|private]` | Create a GitHub repository (defaults to the current directory name, public) and optionally link and push the local repo |
| `ghf`   | `ghf <owner>/<repo>` | Fork a repository and clone the fork locally |
| `gcln`  | `gcln <repo> \| <owner>/<repo> [-d <depth>]` | Clone your own (including private) or any public repository, with optional shallow depth |
| `ghd`   | `ghd [repo]` | Delete a remote repository you own and optionally its local `.git` |
| `ghv`   | `ghv [show\|owner]` | Show or toggle repository visibility, or show its owner |
| `ghnm`  | `ghnm <new_name>` | Rename the current repository on GitHub |
| `gck`   | `gck [branch]` | Switch to a branch, or create it locally and on the remote |
| `gbd`   | `gbd [branch]` | Delete a branch locally and remotely (default branch is protected) |
| `ghadd` | `ghadd <user>...` | Invite one or more collaborators |
| `ghdel` | `ghdel <user>...` | Remove one or more collaborators |
| `ghcls` | `ghcls` | List collaborators and pending invitations |

### Git commands (`git.scripts/`)

| Command | Synopsis | Description |
|---------|----------|-------------|
| `gad`   | `gad [file] [message]` | Stage and commit; opens your editor when no message is given |
| `gst`   | `gst` | Short status (`git status -s`) |
| `gdf`   | `gdf` | Show the working-tree diff |
| `gpl`   | `gpl` | Pull the current branch from its remote |
| `gpsh`  | `gpsh` | Push the current branch to `origin` |
| `gcb`   | `gcb` | Switch back to the previously checked-out branch |
| `gmb`   | `gmb <branch>` | Merge a branch into the current branch |
| `gnm`   | `gnm <new_name>` | Rename the current branch |
| `grst`  | `grst [file\|cmt]` | Discard changes (all or one file), or undo the last commit with a soft reset |
| `glc`   | `glc [show]` | Commit statistics for the current user, or a condensed log |

### Example workflow

Initialize a new project:

```sh
mkdir my-project && cd my-project && git init
```

Create a first file:

```sh
echo "# my-project" > README.md
```

Stage and commit it:

```sh
gad "Initial commit"
```

Create a private GitHub repository, link it and push:

```sh
ghc my-project private
```

Create a feature branch locally and on the remote:

```sh
gck feature/login
```

Commit your work:

```sh
gad "Add login form"
```

Push the branch:

```sh
gpsh
```

Switch back to the previous branch:

```sh
gcb
```

Merge the feature branch:

```sh
gmb feature/login
```

Delete the branch locally and remotely:

```sh
gbd feature/login
```

Invite a collaborator:

```sh
ghadd teammate
```

## Project structure

```
source.controller/
├── gh.scripts/     # GitHub CLI commands
├── git.scripts/    # Local git commands
├── helps/          # --help definitions, one file per command
├── utils/          # Shared checks (repo, remote, gh, connectivity, sudo), colors, spinner
├── setup/          # install.sh, uninstall.sh, help.sh (help-file scaffolding)
└── config/         # Git and GitHub CLI setup guides
```

## Adding a command

1. Create `gh.scripts/<name>.sh` or `git.scripts/<name>.sh` following the structure of an existing script (sources from `utils/`, `--help` handling, a single entry function).
2. Run `./setup/help.sh` to scaffold `helps/<category>/<name>_help.sh`, then fill in its usage text.
3. `chmod u+x` the script and re-run `./setup/install.sh`: already installed commands are skipped.

## Contributing

Issues and pull requests are welcome. Please keep commands small, single-purpose, and consistent with the existing conventions: validate context first, confirm before destructive actions, and provide a `--help` entry.
