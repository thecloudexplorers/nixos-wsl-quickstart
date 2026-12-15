{
  pkgs,
  ...
}:

{
  environment = {
    # Default development package set, structured by category.
    # Source: bearmannl/nixos modules/environment/development-pkgs.nix,
    # minus hugo, beekeeper-studio and sqlitebrowser.
    # Everything (including these dev tools) comes from the single
    # nixos-unstable channel - this is a dev environment, so tools track
    # the latest nixpkgs; versions are still reproducible via flake.lock
    systemPackages = with pkgs; [
      # Version control
      git

      # VSCode itself runs on Windows (Remote-WSL), so it is deliberately
      # NOT installed in this image - that saves the whole editor closure.
      # The Remote-WSL server that Windows VSCode drops into ~/.vscode-server
      # needs wget to bootstrap and the dynamic loader from nix-ld (see
      # modules/common/programs/nix-ld.nix)
      wget

      # NixOS tooling
      mcp-nixos # MCP server for NixOS options, used by editor extensions
      nixd # Nix language server
      nixfmt # Nix formatter
      nixos-anywhere # install NixOS onto bare-metal/remote machines
      nixos-generators # build NixOS images in various formats

      # Python (runtime for the Ansible tooling below)
      python3

      # Ansible
      ansible
      ansible-builder
      ansible-navigator
      ansible-language-server

      # Azure
      azure-cli
      azure-cli-extensions.account
      azure-cli-extensions.ad
      azure-cli-extensions.azure-devops
      azure-cli-extensions.baremetal-infrastructure
      azure-cli-extensions.bastion
      azure-cli-extensions.deploy-to-azure
      azure-cli-extensions.portal
      azure-cli-extensions.ssh
      azure-cli-extensions.subscription
      bicep

      # PowerShell
      powershell

      # Other tools
      jq
    ];
  };

}
