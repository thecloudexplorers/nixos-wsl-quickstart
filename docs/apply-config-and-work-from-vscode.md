# Apply the modular config and work from VSCode

## 1. Open your NixOS terminal

In Windows Terminal or PowerShell:

```powershell
wsl -l -v          # NixOS should show VERSION 2
wsl -d NixOS
```

Your prompt changes to `[nixos@nixos:~]$`. Everything below runs there unless it says Windows.

## 2. Download this repo

Git isn't installed yet, so this borrows it for one command:

```bash
mkdir -p ~/dev
cd ~/dev
nix-shell -p git --run "git clone https://github.com/thecloudexplorers/nixos-wsl-quickstart.git"
cd nixos-wsl-quickstart
```

Keep the clone in your Linux home (`~`), not under `/mnt/c/...`.

## 3. Apply the configuration (first run)

```bash
sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-rebuild switch --flake .#nixos-wsl
```

- `NIX_CONFIG=...` enables flakes for this one run. The repo's config enables them permanently afterwards. (Newer
  `nixos-rebuild` rejects `--extra-experimental-features`.)
- `.#nixos-wsl` selects the `nixos-wsl` config from `flake.nix`. Don't use `nixos-wsl-basic`, which has no git.
- It takes a few minutes while it downloads packages.

## 4. Restart the distro

Restarting is advisable. It makes sure the hostname, `PATH`, other environment settings and any `wsl.*` options from
the new configuration are fully applied. A shell that was already open keeps its old environment.

Run this from a **separate Windows PowerShell or Command Prompt window**, not inside the NixOS terminal. Terminating
the distro closes the session you are typing in, so the command can't finish from within it.

1. Close all your NixOS terminal windows.
2. Open a new **Windows PowerShell** window and run:

   ```powershell
   wsl --terminate NixOS
   ```

3. Start the distro again in that window:

   ```powershell
   wsl -d NixOS
   ```

## 5. Check it worked

```bash
hostname       # nixos-wsl
git --version  # prints a version number
```

## 6. Optional: set a password

The `initialPassword` in the repo has no effect, because the `nixos` user already exists. `sudo` works without a
password. To set one anyway:

```bash
passwd
```

## 7. Open it in VSCode

1. On Windows, install VSCode and the **WSL** extension (`ms-vscode-remote.remote-wsl`).
2. In VSCode, press `F1` and choose `WSL: Connect to WSL using Distro...`, then pick `NixOS`.
3. Choose `File > Open Folder...` and enter `/home/nixos/dev/nixos-wsl-quickstart`.

The first connection takes a moment while VSCode installs its server. `nix-ld` and `wget` are already provided by the
config.

**Optional shortcut:** once VSCode is installed on Windows and you have restarted the distro (step 4), running
`code .` from `~/dev/nixos-wsl-quickstart` can work. It depends on Windows `PATH` entries being appended in WSL, so
don't rely on it. If it prints `command not found`, use the steps above.

## 8. Tell git who you are

Git signs commits with an SSH key, so set this up before your first commit:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
ssh-keygen -t ed25519 -C "you@example.com"
git config --global user.signingkey ~/.ssh/id_ed25519.pub
mkdir -p ~/.config/git
echo "you@example.com $(cat ~/.ssh/id_ed25519.pub)" > ~/.config/git/allowed_signers
cat ~/.ssh/id_ed25519.pub
```

Press Enter through the `ssh-keygen` prompts. A passphrase is optional but recommended. Copy the last output line. In
GitHub, go to Settings, then SSH and GPG keys, and add it twice: once as an **Authentication key** and once as a
**Signing key**.

## 9. Later changes

After editing files in the repo, apply them with:

```bash
cd ~/dev/nixos-wsl-quickstart
sudo nixos-rebuild switch --flake .#nixos-wsl
```
