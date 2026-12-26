{ pkgs, ... }: {
  home.packages = with pkgs; [
    # bshchk
    # topf
    (callPackage ../../../../pkgs/topf.nix {})
    pipenv
    nodejs # Needed for pre-commit for whatever reasons
    shellcheck
    shfmt
    uv
    # topf dependency
    vals
  ];
}
