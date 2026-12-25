# homebrew-paddock

Homebrew tap for the **Paddock host**: the service that runs coding agents for a Paddock account on your own
computer. The host connects to the Paddock web app (https://paddock.astroafamado.com), takes the runs queued for
this computer, and runs Claude Code for them in isolated git worktrees. Your code and your Claude login stay on
this computer.

The package is a prebuilt release. It needs no source checkout and no build on your computer.

## Install

```sh
brew install astroafamadolda/paddock/host
```

Then connect the computer to your account. Get the key on the Account screen of the Paddock web app
(Computers, Add a computer):

```sh
paddock connect mck_...
```

`paddock connect` does these steps and prints `ok` or the reason for each one:

1. Checks the key.
2. Installs what the host needs and is missing: git, Docker (Colima on macOS), JDK 25, Claude Code, the GitHub CLI,
   and the host database (the Docker container `mc-pg`, PostgreSQL 16).
3. Writes the computer key to `~/mc/node/node.json` (mode 0600).
4. Deploys the host release to `~/mc/server` and starts it on port 8080.
5. Starts the host at login (LaunchAgent `com.paddock.node` on macOS, systemd user unit `paddock-node` on Linux).
6. Waits until the web app shows the computer as registered.
7. Installs the **sceptical-agentic** Claude Code plugin for your user from the plugin copy in this package.

When a step fails, the command stops and prints the log file path. Run it again after you fix the cause.

## Requirements

- macOS or Linux. This tap does not cover Windows: the Account screen shows the Windows command.
- Homebrew. The formula installs `minisign`, which checks the signature of an update.
- A Claude Code login (`claude` in a terminal) on this computer. The host runs Claude Code with your login.
- Docker for the knowledge and metrics services of the plugin. On macOS, `paddock connect` installs Colima.

## Daily commands

| Command | Does |
|---|---|
| `paddock connect <key> [--bff <url>]` | Connects this computer to an account. `--bff` is for a self-hosted web app. |
| `paddock restart` | Deploys the installed package and updates the sceptical-agentic plugin. |
| `paddock mcp` | Adds this host to Claude Code as the MCP server `paddock`, so your own sessions can queue runs. |
| `paddock version` | Prints the package version and its commit. |

## Update

```sh
brew update
brew upgrade host
paddock restart
```

`brew upgrade` only replaces the package. The host continues to use the old release until `paddock restart`.
The restart refuses while a run is in progress on this computer. In that case, try again when the run is done.

## The sceptical-agentic plugin

The package contains the sceptical-agentic plugin in `$(brew --prefix)/opt/host/libexec/plugin`. The
host installs it for your user in two ways:

- `paddock connect` installs it (step 7 above).
- The "Install sceptical-agentic on every computer" button in the web app tells each connected host to install it.

Both install from the folder in this package, not from the network. After `brew upgrade host`,
`paddock restart` updates the plugin to the version in the new package.

## Uninstall

macOS:

```sh
launchctl bootout gui/$(id -u)/com.paddock.node
rm ~/Library/LaunchAgents/com.paddock.node.plist
brew uninstall host
```

Linux:

```sh
systemctl --user disable --now paddock-node.service
rm ~/.config/systemd/user/paddock-node.service
brew uninstall host
```

To remove the plugin too:

```sh
claude plugin uninstall sceptical-agentic@sceptical-agentic-mkt --scope user
claude plugin marketplace remove sceptical-agentic-mkt
```

The host data (`~/mc`: releases, logs, the computer key, client work folders) stays on disk. Delete it yourself
if you do not need it. Remove the computer from the Account screen of the web app too.

## Packages

Each release has the package `paddock-host-<version>-<platform>.tar.gz` and, for macOS on Apple silicon, the bottle
`host-<version>.arm64_sonoma.bottle.tar.gz`. The formula `Formula/host.rb` points to both with their sha256.
