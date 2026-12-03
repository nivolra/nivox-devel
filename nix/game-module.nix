# Module for Gaming Support on NixOS

{ pkgs, ... }:

{
  # System Packages
  environment.systemPackages = with pkgs; [
    mangohud
  ];

  # Enable Gamemode Daemon.
  programs.gamemode.enable = true;
}
