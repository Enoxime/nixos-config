{ pkgs, username, hostname, userExtraGroups, ... }: {
  sops.secrets.ssh_key = {
    mode = "0400";
    owner = username;
    group = username;
    path = "/home/${username}/.ssh/${username}_${hostname}";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users = {
    users = {
      "${username}" = {
        createHome = true;
        isNormalUser = true;
        group = "${username}";
        extraGroups = userExtraGroups;
        shell = pkgs.zsh;
        hashedPasswordFile = "/persist/home/${username}/hashedPasswordFile";
        autoSubUidGidRange = true;
      };
    };

    groups = {
      "${username}" = {
        name = "${username}";
        members = [
          "${username}"
        ];
      };
    };
  };

  programs.zsh.enable = true;

  systemd.tmpfiles.rules = [
    "d /home/${username}/.ssh 0750 ${username} ${username} -"
    "d /home/${username}/mnt 0750 ${username} ${username} -"
    "d /home/${username}/mnt/tempon 0750 ${username} ${username} -"
    "d /home/${username}/.local 0750 ${username} ${username} -"
    "d /home/${username}/.local/bin 0750 ${username} ${username} -"
    "d /home/${username}/.secrets 0750 ${username} ${username} -"
  ];
}
