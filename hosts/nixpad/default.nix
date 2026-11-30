{ lib, ... }:
let
  root-config-dir = ./../..;
in
{
  arf = {
    cli.theme = "kolo";
    remoteBuilds = {
      localCores = 6;
      localMaxJobs = 2;
    };
  };

  imports = [
    ./hardware-configuration.nix
  ]
  ++ lib.lists.forEach [
    "/roles/laptop.nix"
    "/system/jenn.nix"
    "/desktop-env/plasma.nix"
    "/system/systemd-boot.nix"
    "/services/virt-manager.nix"
    "/apps/cli/distrobox.nix"
  ] (p: root-config-dir + p);

  networking.hostName = "nixpad"; # Define your hostname.
  system.stateVersion = "25.11"; # Did you read the comment?
}
