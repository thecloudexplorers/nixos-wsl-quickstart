{
    ...
}:

{
    programs = {
        git = {
            enable = true;

            lfs = {
                enable = true;
            };

            prompt = {
                enable = false;
            };

            # Generic team defaults, applied system-wide via /etc/gitconfig.
            # Personal bits (user.name, user.email, signing key path) are
            # deliberately NOT set here - configure those per user in the CLI
            # (`git config --global ...`) or in your own configuration.
            # Commit/tag signing with SSH keys is expected: each user populates
            # their own key in ~/.ssh and their allowed signers in the file below
            config = {
                commit = {
                    gpgsign = true;
                };
                tag = {
                    gpgsign = true;
                };
                gpg = {
                    format = "ssh";
                    ssh = {
                        # Users add their trusted signers' public keys to this
                        # file (per user, so ~ expands to the invoking user's home)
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