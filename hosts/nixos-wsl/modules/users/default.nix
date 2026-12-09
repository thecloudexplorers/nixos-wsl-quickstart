{
  ...
}:

{
  users = {
    mutableUsers = true;
    # If you prefer to split apart the groups config
    # in another file, you can of course
    groups = {
      acme = {
        name = "acme";
        gid = 991;
      };
    };

    users = {
      # The default NixOS-WSL user. Every fresh install already has this
      # user, so no rename is needed. If you do want a custom username,
      # follow: https://nix-community.github.io/NixOS-WSL/how-to/change-username.html
      nixos = {
        name = "nixos";
        description = "NixOS";
        home = "/home/nixos";
        group = "users";
        # Sets the initial password so `sudo` works out of the box.
        # CHANGE THIS to something unique before deploying - anyone
        # knowing this value can sudo on a fresh install. After the
        # first login you can change it any time using `passwd` and the
        # initial password will not be re-inforced afterwards
        initialPassword = "ChangeMe01!";
        createHome = true;
        homeMode = "700";
        isSystemUser = false;
        isNormalUser = true;
        extraGroups = [
          "networkmanager"
          "wheel"
          "acme"
        ];
      };
    };
  };

}
