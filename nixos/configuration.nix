{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./wifi-diagnostics.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader = {
    efi.efiSysMountPoint = "/boot";
    efi.canTouchEfiVariables = true;
    systemd-boot.enable = true;
    systemd-boot.configurationLimit = 10;
  };

  # this might help with wifi chip not loading on boot, not sure
  # we can also try restarting the drivers with
  # sudo modprobe -r mt7925e && sudo modprobe mt7925e
  # -r meas remove/unmount and then calling it again means mount it again
  boot.extraModprobeConfig = ''
    options mt7925e disable_aspm=1
  '';

  # removes stale builds on a weekly basis
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nixpkgs.config.allowUnfree = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  networking = {
    hostName = "ms"; # Define your hostname.
    # Configure network connections interactively with nmcli or nmtui.
    networkmanager.enable = true;

    firewall = {
      allowedTCPPorts = [
        8080
        8081
        8082
        8083
        8084
        8085
      ];
    };
  };

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # services.displayManager.ly.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd mango";
        user = "greeter";
      };
    };
  };

  services.tailscale.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.ms = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  programs = {
    mango.enable = true;
    fish.enable = true;
    # installs neovim and sets EDITOR/VISUAL=nvim (overrides the nano default)
    neovim = {
      enable = true;
      defaultEditor = true;
    };
    # needed for expo dev work
    nix-ld.enable = true;
    # start ssh agent
    ssh.startAgent = true;

    # setup steam
    steam.enable = true;
    gamemode.enable = true;
    gamescope.enable = true;
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    wezterm
    greetd
    tuigreet
    bluetui
    vivaldi
    # nix lsp and formatter
    # it's needed here at the root for it work on these files
    nil
    nixfmt
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.mononoki
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # point ~/.config/nvim at the copy tracked in this repo
  # -T so an existing real directory is left alone instead of getting a
  # nested nvim/nvim symlink; move it out of the way by hand if that happens
  system.activationScripts.userNvimConfig.text = ''
    mkdir -p /home/ms/.config
    ln -sfnT /home/ms/Work/dotfiles_nixos/.config/nvim /home/ms/.config/nvim || true
    chown -h ms:users /home/ms/.config/nvim || true
  '';

  system.activationScripts.rootNvimConfig.text = ''
    mkdir -p /root/.config /root/.local/share
    ln -sfn /home/ms/.config/nvim /root/.config/nvim
    ln -sfn /home/ms/.local/share/nvim /root/.local/share/nvim
  '';

  system.stateVersion = "26.05";

}
