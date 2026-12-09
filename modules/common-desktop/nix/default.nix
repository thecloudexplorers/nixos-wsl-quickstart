{
  ...
}:

{
  nix = {
    settings = {
      # root and @wheel are trusted by default; add your own username
      # here if your user is not in the wheel group
      trusted-users = [
        "@nix-admin"
      ];
    };
  };
  
}