# Module for Theming your Desktop in NixOS

{ pkgs, ... }:

{
  fonts.fontDir.enable = true;
  fonts.packages = with pkgs; [   
    nerd-fonts.hurmit 
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [

    # Bibata Mouse Cursor Theme.
    bibata-cursors

    # Papirus Icon Theme with custom color.
    (papirus-icon-theme.override { color = "adwaita"; }) 
  
  ];
}
