# Installing NixOS-WSL on Windows

If you would like to get started using NixOS while remaining on Windows,
[Windows Subsystem for Linux (WSL)](https://learn.microsoft.com/en-us/windows/wsl) is one of the options at your
disposal.

There is a community based NixOS distro available specifically for WSL, aptly named
[NixOS-WSL](https://nix-community.github.io/NixOS-WSL).

There are two main steps to install NixOS-WSL:

1. [Installing WSL itself](https://learn.microsoft.com/en-us/windows/wsl/install)
2. [Installing the NixOS-WSL distro](https://nix-community.github.io/NixOS-WSL/install.html)

## Scripted download & install of NixOS-WSL

Prerequisite: WSL itself must already be installed (`wsl --install --no-distribution` in PowerShell, then reboot), and
for the scripted `--from-file` install you need WSL >= 2.4.4 (on older versions use `wsl --import`, see the
[official install docs](https://nix-community.github.io/NixOS-WSL/install.html)).

In order to speed up the installation of NixOS-WSL [this script](/scripts/install-wsl.ps1) automates it for you. It is a
 fairly simple script containing only the following steps (in case you want to run them manually):

1. `$packageUrl = "https://github.com/nix-community/NixOS-WSL/releases/download/2611.7.3/nixos.wsl"` | The script pins a
    specific release for reproducibility. To always grab the newest release instead, use `releases/latest/download/nixos.wsl` in the URL.
2. `$outPath = "$($env:USERPROFILE)\Downloads\$($packageFile)"` | Store the downloaded wsl file in the local users'
    Downloads folder.
3. `Invoke-WebRequest -Uri $packageUrl -OutFile "$outPath" -Method Get` | Actually download the file, and store it in
    the outpath.
4. `Invoke-Expression "wsl.exe --install --from-file $($outPath)"` | Start the wsl installation and use the nixos.wsl
    file as the distro (instead of the default WSL distros like Ubuntu).
5. From the commandline (in Windows) run the final validation: `wsl -l -v`
   1. And if it isn't version 2, run: `wsl --set-version <distro name> 2` | The distro name most likely being NixOS.

From this point on you will be able to run NixOS WSL from your Windows Terminal!

> If you would like to change the default username of the NixOS-WSL user, please read this first:
> [https://nix-community.github.io/NixOS-WSL/how-to/change-username.html](https://nix-community.github.io/NixOS-WSL/how-to/change-username.html)
> NixOS-WSL works almost completely like NixOS for configuration purposes. The exception is the default username needing
> to be renamed according to the specific steps, and defined in the configuration as such
> `wsl.defaultUser = "<your user name>";`

## Using flakes

Okay, so what do you now actually 'do' in NixOS-WSL? Well, get familiar with [NixOS in general](https://nixos.wiki/wiki/Overview_of_the_NixOS_Linux_distribution), [Nix Language Basics](https://nix.dev/tutorials/nix-language), and [Nix Flakes](https://nixos.wiki/wiki/Flakes).

Interestingly, once you are proficient in the use of NixOS configurations, you can even perform the
installation/configuration of NixOS-WSL itself using the Nix language.

Flakes are a bit abstract if all of NixOS is new to you, but it is recommended to just take the plunge and start using
them from the start. They are very popular in the community and will increase the likelihood of being able to find
examples you can reverse-engineer to learn by example.

Want to get started using Nix Flakes *in NixOS-WSL*? Here you go:

- [https://nix-community.github.io/NixOS-WSL/how-to/nix-flakes.html](https://nix-community.github.io/NixOS-WSL/how-to/nix-flakes.html)

## Using VSCode from Windows (Remote-WSL)

The primary setup is to run VSCode **on Windows** and connect into the NixOS-WSL distro with the Remote-WSL extension.
For that, the NixOS image does **not** need the `vscode` package at all - Windows VSCode installs its own server into
`~/.vscode-server` inside the distro, and the `code` command still works from within WSL via Windows interop. This keeps
 the image smaller; the repo therefore does not install `vscode` in the image.

On the Windows side:

1. Install [VSCode for Windows](https://code.visualstudio.com/) (full Microsoft build - not Codium - if you want all
    Microsoft functionality).
2. Install the `ms-vscode-remote.remote-wsl` extension in Windows VSCode. No extensions or settings are managed from the
    NixOS side - install whatever you need imperatively in VSCode.
3. Open a folder in WSL via `File > Open Folder...` (WSL) or `code .` from the WSL shell.

On the NixOS-WSL side, this repo already provides what the remote server needs (see `modules/common/programs/nix-ld.nix`
and the `wget` package):

- `programs.nix-ld.enable = true;` - provides `/lib64/ld-linux-x86-64.so.2`, which the prebuilt Node.js binary of the
   remote server requires. nix-ld lives in nixpkgs itself, so it tracks `nixos-unstable` directly and does not lag
   behind specific VSCode server versions (unlike patch-based workarounds such as `nixos-vscode-server`, which need
   fixes per server release).
- `wget` - used by the remote server bootstrap.

See also the upstream docs: [NixOS-WSL - Setup VSCode Remote](https://nix-community.github.io/NixOS-WSL/how-to/vscode.html).

> If you *do* want to run the VSCode GUI from inside WSL (via WSLg) instead of Remote-WSL, install the `vscode` package
> yourself (`nix-env -iA nixpkgs.vscode` or add it to `environment.systemPackages`). The modular host sets
> `wsl.startMenuLaunchers = true;`, which automatically creates Windows Start Menu shortcuts for GUI applications
> installed into the default user's profile. For display scaling of WSLg GUI apps, set `export GDK_SCALE=2` in
> `~/.bashrc` and create `%UserProfile%\.wslgconfig` on Windows with:
>
> ``` config file
> [system-distro-env]
> WESTON_RDP_DEBUG_DESKTOP_SCALING_FACTOR=100
> ```
