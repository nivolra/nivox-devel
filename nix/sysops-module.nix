# Module for automating GCs, Nix Store Optimization 

{ ... }:

{
  # Optimize Nix Store.
  nix.optimise.automatic = true;
  # nix.optimise.dates = [ "03:45" ]; # Optional; allows customizing optimisation schedule

  # Garbage Collection.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Automatic Upgrades (Channel based).
  system.autoUpgrade = {
    enable = true;
    dates = "12:00";
    randomizedDelaySec = "45min";
    allowReboot = false;  # Set to true if you want automatic reboots
  };
}
