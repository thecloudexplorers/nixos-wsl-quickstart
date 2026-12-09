{
  osConfig,
  ...
}:
let
  # If you generate ssh keys for commit signing per host, per forge/organization
  # you never have to configure Git manually again with HomeManager :)
  signingKeyPath = "~/.ssh/signing-github-${osConfig.networking.hostName}.pub";
in
{
  # Most NixOS options have their 'personal' variant here in Home Manager options
  programs = {
    git = {
      enable = true;
      # In case you use git commit signing (you should!)
      signing = {
        key = signingKeyPath;
        # Since home-manager 26.11 the default signing format is unset,
        # so declare it explicitly
        format = "ssh";
      };
      # As of home-manager 26.11 all git config lives under `settings`
      # (the userName/userEmail/extraConfig options were removed).
      # Configure your username & email once here, instead of manually on
      # every fresh host configuration. Fill in your own values - these
      # get stored into the --global scope of this user
      settings = {
        user = {
          name = "Your Name";
          email = "you@example.com";
        };
        # Any additional Git config settings like you normally
        # would using `git config --global commit.gpgsign true` for instance
        commit = {
          gpgsign = true;
        };
        tag = {
          gpgsign = true;
        };
        gpg = {
          format = "ssh";
          ssh = {
            # Ensure you have actually added your allowed signers public
            # keys to this file on the drive or git will error out in use
            allowedSignersFile = "~/.config/git/allowed_signers";
          };
        };
        init = {
          defaultBranch = "main";
        };
        pull = {
          ff = "only";
          rebase = true;
        };
        merge = {
          ff = false;
        };
      };
    };
  };

}