{ pkgs, lib, ... }:
{
    imports = [
        #./modules
        ./hardware-configuration.nix

        ../common/laptop/configuration.nix
        ../common/laptop/services.nix
        ../common/laptop/user-wilnil.nix

        ../../modules/luks-btrfs-subvolumes.nix

        ../../modules/desktop-sway.nix
        ../../modules/driver-nvidia.nix
        ../../modules/openrazer.nix
        ../../modules/steam.nix
        ../../modules/ssh-server.nix

        ../../modules/kernel-latest.nix
    ];

    networking.hostName = "phoenix"; # Define your hostname.
    networking.firewall.allowedTCPPorts = [ 3389 ]; # RDP

    # Pin the LTS kernel; the shared laptop config uses linuxPackages_latest,
    # and boot.kernelPackages is a "pkg" option (unique), so it needs mkForce.
    boot.kernelPackages = lib.mkForce pkgs.linuxPackages_6_18;

    programs.mosh.enable = true;

    wilnil.system.primaryDrive = "/dev/sda";
}
