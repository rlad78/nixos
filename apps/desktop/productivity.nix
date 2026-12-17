{ pkgs, ... }:
{
  users.users.richard.packages = with pkgs; [
    onlyoffice-desktopeditors
    obsidian
  ];

  services.flatpak.packages = [
    "tech.dongdongbh.mindwtr"
  ];
}
