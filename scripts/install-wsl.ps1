# read: https://learn.microsoft.com/en-us/windows/wsl/install
# read: https://nix-community.github.io/NixOS-WSL/install.html
# read: https://nix-community.github.io/NixOS-WSL/how-to/change-username.html
# read: https://nix-community.github.io/NixOS-WSL/how-to/nix-flakes.html

$forge = "github.com"
$organization = "nix-community"
$repo = "NixOS-WSL"
# Pin the NixOS-WSL release to install. Find the latest tag at:
# https://github.com/nix-community/NixOS-WSL/releases
# (or use "latest" instead of $packageVersion in the URL below to always
# grab the newest release)
$packageVersion = "2611.7.3"
$packageFile = "nixos.wsl"
$packageUrl = "https://$($forge)/$($organization)/$($repo)/releases/download/$($packageVersion)/$($packageFile)"

$outPath = "$($env:USERPROFILE)\Downloads\$($packageFile)"

# -UseBasicParsing avoids the IE progress-bar overhead on large downloads
Invoke-WebRequest -Uri $packageUrl -OutFile "$outPath" -Method Get -UseBasicParsing

# Requires WSL >= 2.4.4. On older WSL versions use instead:
#   wsl.exe --import NixOS "$($env:USERPROFILE)\NixOS" $outPath --version 2
Invoke-Expression "wsl.exe --install --from-file $($outPath)"

# Don't forget to: wsl -l -v
# And if it isn't version 2, run: wsl --set-version <distro name> 2
