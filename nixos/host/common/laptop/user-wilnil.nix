
{ config, lib, pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.wilnil = {
    isNormalUser = true;
    description = "Willard";
    extraGroups = [ "networkmanager" "wheel" "dialout" ];
    packages = with pkgs; [
      ansible
      ansible-lint
      bambu-studio # TODO: Add maker user packages
      blender
      btop
      discord
      direnv
      chirp
      #chromium # Fuck chromium and its domineering-ass defaults
      easyeffects
      element-desktop
      freecad
      gcc
      gh
      gimp
      go
      gopls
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
      nextcloud-client
      nmap
      openbao
      opencode
      openssl
      prusa-slicer
      unstable.pi-coding-agent
      qpwgraph
      remmina
      signal-desktop
      slack
      snowemu
      sshfs
      terraform
      thunderbird
      speedcrunch
      tiled
      trilium-desktop
      vlc
      woodpecker-cli
      yt-dlp
      wireshark
    ];
    shell = pkgs.zsh;
  };

  nixpkgs.config.permittedInsecurePackages = [
    "electron-40.10.5"
  ];
}
