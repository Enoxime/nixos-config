_: {
  networking = {
    # hosts = {
    #   # "127.0.0.1" = ["garage.garage"];
    # };

    bridges = {
      externalbr0 = {
        interfaces = ["wlan0"];
      };
    };

    # interfaces = {
    #   externalbr0 = {
    #     useDHCP = true;
    #   };
    # };
  };
}
