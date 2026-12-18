{
  pkgs,
  host,
  ...
}: {
  imports = [
    /etc/nixos/hardware-configuration.nix
    ./local-packages.nix
    ../../nixos/modules/common
    ../../nixos/modules/desktop
    ../../nixos/modules/gaming
  ];

  hardware = {
    # Enables support for the laptops keyboard backlight and power-management
    tuxedo-rs = {
      enable = true;
      tailor-gui.enable = true;
    };

    tuxedo-drivers.enable = true;

    nvidia.prime = {
      sync.enable = true;

      nvidiaBusId = "PCI:1:0:0";
      intelBusId = "PCI:0:2:0";
    };

    ckb-next.enable = true;
  };

  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  environment.systemPackages = [pkgs.home-manager];

  networking.hostName = host.hostname;

  system.stateVersion = host.stateVersion;

  # boot.kernelParams = [ "pcie_port_pm=off" "pcie_aspm.policy=performance" ];
  boot = {
    kernelModules = ["it87"];
    kernelPackages = pkgs.linuxPackages_zen;
  };

  gpu.nvidia.enable = true;

  desktop = {
    niri.enable = true;
    shell = "noctalia";
    displayManager.noctalia-greeter.enable = true;
    /*
    displayManager.sddm = {
      enable = true;
      hyprddm.variant = "jake_the_dog"; # whatever that host used in its sddm-theme.nix
    };
    */
  };
}
