{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    btop
    duf
    dust
    minicom
    unzip
    udftools
    zellij
    glow
  ];

  users.users.richard.extraGroups = [ "dialout" ];
}
