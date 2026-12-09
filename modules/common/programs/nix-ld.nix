{
  ...
}:

{
  programs = {
    # Provides /lib64/ld-linux-x86-64.so.2 so foreign (prebuilt) binaries can
    # run on NixOS. Needed for the VSCode Remote-WSL server, which downloads
    # a stock Node.js binary that expects the dynamic loader at that path.
    # nix-ld lives in nixpkgs itself, so it tracks nixos-unstable directly -
    # unlike patch-based workarounds (e.g. nixos-vscode-server) it does not
    # lag behind specific VSCode server versions.
    # See https://nix-community.github.io/NixOS-WSL/how-to/vscode.html
    nix-ld = {
      enable = true;
    };
  };

}
