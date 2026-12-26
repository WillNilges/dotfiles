
{ config, lib, pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.wilnil = {
    isNormalUser = true;
    description = "Willard";
    extraGroups = [ "networkmanager" "wheel" "dialout" ];
    packages = with pkgs; [
      ansible
      #bambu-studio # TODO: Add maker user packages
      blender
      btop
      unstable.pi-coding-agent
      discord
      direnv
      easyeffects
      # element-desktop
      freecad
      gcc
      gimp
      gh
      gnucash
      helix
      inkscape
      ironwail
      jq
      kdePackages.kate
      kdePackages.kamoso
      kdePackages.kdenlive
      kdePackages.okular
      # kicad # TODO: Add maker user packages (kicad is fucking huge)
      krita
      kubectl
      kubelogin-oidc
      kubernetes-helm
      libreoffice
      mesa-demos
      mosh
      openbao
      qpwgraph
      signal-desktop
      slack
      speedcrunch
      tiled
      trilium-desktop
      vlc
      yt-dlp
      wireshark
    ];
    shell = pkgs.zsh;
  };

  nixpkgs.config.permittedInsecurePackages = [
    "electron-40.10.5"
  ];
}
