{ config, ... }: {
  sops.secrets.ssh_config = {
    mode = "0400";
    path = "${config.home.homeDirectory}/.ssh/config.d/secret";
  };

  programs.ssh.includes = [ "~/.ssh/config.d/secret" ];
}
