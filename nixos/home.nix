{ pkgs, ... }:

{
  imports = [
    ./waybar.nix
    ./rofi.nix
    ./mango.nix
    ./omp.nix
    ./yazi.nix
    ./mpv.nix
    ./imv.nix
    ./obs.nix
  ];

  home.username = "ms";
  home.homeDirectory = "/home/ms";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
    #background image
    swaybg
    # gcc and gnumake needed for telescope
    gcc
    gnumake
    # fzf and ripgrep also needed for telescope / neovim
    fzf
    ripgrep
    # lua formatter
    stylua
    # wlr-randr for screen info and other stuff
    wlr-randr
    claude-code

    # screen capture
    grim
    slurp
    swappy
    # copy image to clipboard
    wl-clipboard
    # postgres: nicer psql
    pgcli
    # llama server for local llms (vulkan build so it runs on the radeon igpu)
    llama-cpp-vulkan
    # nvim-treesitter builds its parsers with these
    tree-sitter
    bun
    antigravity-cli
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/ms/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    LLAMA_ARG_PORT = "9931";
    # offload every layer to the gpu
    LLAMA_ARG_N_GPU_LAYERS = "99";
    LLAMA_ARG_CTX_SIZE = "65536";
    LLAMA_ARG_N_PARALLEL = "1";
    # default model, so a bare `llama serve` loads it
    LLAMA_ARG_HF_REPO = "unsloth/Qwen3.8-27B-GGUF:Q4_K_M";
    LLAMA_CPP_BASE_URL = "http://localhost:9931";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fish.enable = true;

}
