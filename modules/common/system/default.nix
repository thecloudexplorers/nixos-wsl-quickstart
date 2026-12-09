{
  ...
}:

{
  system = {
    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    # NOTE: this tracks the release of the installed NixOS-WSL image
    # (2611.x images are built from nixos-26.11), NOT the nixpkgs channel
    # used in flake.nix - so it stays "26.11" even though packages come
    # from nixos-unstable. Bump it only when installing a fresh image built
    # from a newer release (e.g. a 2705.x image -> "27.05").
    stateVersion = "26.11"; # Did you read the comment?
  };

}