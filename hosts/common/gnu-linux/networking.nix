{ pkgs, hostname, config, username, ... }: {
  sops.secrets."wireguard/homelab/mgmt" = {
    mode = "0440";
    owner = "${username}";
    group = "${username}";
  };
  sops.secrets."wireguard/homelab/compass" = {
    mode = "0440";
    owner = "${username}";
    group = "${username}";
  };

  networking = {
    hostName = "${hostname}";
    networkmanager = {
      enable = true;
      wifi.backend = "iwd";
    };

    # wireless.iwd = {
    #   enable = true;
    #   settings = {
    #     Network = {
    #       EnableIPv6 = true;
    #     };
    #   };
    # };

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    firewall = {
      enable = true;
      # trustedInterfaces = [
      #   "virbr0"
      # ];
    };
    nftables.enable = true;

    # This config does not exists
    # dhcpd = {
    #   # no need to wait interfaces to have an IP to continue booting
    #   wait = "background";
    #   # avoid checking if IP is already taken to boot a few seconds faster
    #   extraConfig = "noarp";

    #   persistent = true;
    # };

    enableIPv6 = true;

    wg-quick.interfaces = {
      homelab-mgmt = {
        autostart = false;
        configFile = config.sops.secrets."wireguard/homelab/mgmt".path;
      };
      homelab-compass = {
        autostart = false;
        configFile = config.sops.secrets."wireguard/homelab/compass".path;
      };
    };
  };

  environment.systemPackages = with pkgs; [
    iwd
  ];
}
