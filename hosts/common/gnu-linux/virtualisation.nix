{ pkgs, ...}: {
  # Virtualization / Containers
  virtualisation = {
    oci-containers.backend = "podman";

    libvirtd = {
      enable = true;
      # Avoid Include of root-owned /nix/store ssh_config.d from rootless userns.
      sshProxy = false;
      qemu = {
        # Enable TPM emulation (optional)
        swtpm.enable = true;
      };
    };

    # Enable USB redirection (optional)
    spiceUSBRedirection.enable = true;

    # https://nixos.wiki/wiki/Podman
    podman = {
      enable = true;
      autoPrune.enable = true;
      # Create a `docker` alias for podman, to use it as a drop-in replacement
      dockerCompat = false;
      # Required for containers under podman-compose to be able to talk to each other.
      defaultNetwork.settings.dns_enabled = true;
    };

    containers = {
      enable = true;
      storage.settings.storage.driver = "btrfs";
    };
  };

  # NixOS option (not Home Manager): prevents /etc/ssh/ssh_config from including
  # the root-owned systemd ssh proxy config, which fails OpenSSH's Include
  # permission check inside rootless podman's user namespace.
  programs.ssh.systemd-ssh-proxy.enable = false;

  environment.systemPackages = with pkgs; [
    qemu
    spice
    spice-protocol
  ];

  # Add 'newuidmap' and 'sh' to the PATH for users' Systemd units.
  # Required for Rootless podman.
  # systemd.user.extraConfig = ''
  #   DefaultEnvironment="PATH=/run/current-system/sw/bin:/run/wrappers/bin:${lib.makeBinPath [ pkgs.bash ]}"
  # '';

  # https://wiki.nixos.org/wiki/QEMU
  systemd.tmpfiles.rules = [ "L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware" ];
}
