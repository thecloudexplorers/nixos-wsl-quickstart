{
  description = "A quickstart flake for using NixOS-WSL. Switch configurations depending on the intended experience level.";

  # Load various input modules to ensure references to the required sources
  inputs = {
    # NOTE: nixos-unstable on purpose - this is a development/engineer
    # environment, so dev tools should track the latest nixpkgs.
    # This does NOT change system.stateVersion: that stays at the release
    # of the installed NixOS-WSL image (see modules/common/system), not at
    # the nixpkgs channel. If you instead want a stable channel, use
    # "github:NixOS/nixpkgs/nixos-YY.MM" here.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Load the community driven NixOS common definitions
    # (repo was renamed from nixos-common to nix-modules-catalog)
    nixos-modules-catalog.url = "github:thecloudexplorers/nix-modules-catalog/main";

    # Enable the use of NixOS-WSL configurations in this flake
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      # Keep the lib used by the NixOS-WSL module in sync with our nixpkgs
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NOTE: no home-manager input on purpose - this quickstart is a generic
    # system-level building block; user-level dotfiles are out of scope.
    # VS Code extensions are used via nixpkgs' vendored `pkgs.vscode-extensions`
    # set, so no separate nix-vscode-extensions input is needed either
  };

  outputs = {
    nixpkgs,
    nixos-modules-catalog,
    nixos-wsl,
    ...
  }:

  {
    # Implement various configurations in one flake for modular declaration
    nixosConfigurations = {
      # Reference the following name as config during nixos-rebuild
      nixos-wsl-basic = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # Ensure the nixos-wsl module is loaded
          nixos-wsl.nixosModules.default
          # Load shared NixOS modules from the modules catalog - this small example helps
          # understand how nixos modules work within flakes
          # and is not required for your own flake
          nixos-modules-catalog.nixosModules.localization-en_nl
          # Load the specific host configuration
          ./hosts/nixos-wsl-basic/configuration.nix
        ];
      };
      # Reference the following name as config during nixos-rebuild
      nixos-wsl = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # Ensure the nixos-wsl module is loaded
          nixos-wsl.nixosModules.default
          # Load shared NixOS modules from the modules catalog - this small example helps
          # understand how nixos modules work within flakes
          # and is not required for your own flake
          nixos-modules-catalog.nixosModules.localization-en_nl
          # Load the specific host configuration
          ./hosts/nixos-wsl/configuration.nix
        ];
      };
      # Add your own configurations here and then execute the command:
      # `sudo nixos-rebuild --flake /path/to/flake#your-configuration-name`
    };
  };
}
