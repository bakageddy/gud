{
  config,
  pkgs,
  zen-browser,
  nixgl,
  programs,
  ...
}:
{
  targets.genericLinux = {
    enable = true;
    nixGL = {
      packages = nixgl.packages;
      defaultWrapper = "mesa";
      vulkan.enable = true;
    };
  };

  home.username = "dinesh-24010"; # CHANGE THIS TO YOUR USERNAME
  home.homeDirectory = "/home/dinesh-24010"; # CHANGE THIS TO YOUR HOME DIRECTORY
  # programs.chromium = {
  #   enable = true;
  #   package = pkgs.ungoogled-chromium;
  #   commandLineArgs = [
  #     "--no-sandbox"
  #     "--enable-features=UseOzonePlatform"
  #     "--ozone-platform=wayland"
  #   ];
  # };

  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;
  };

  home.packages = with pkgs; [
    # (config.lib.nixGL.wrap quickshell)
    # performance of these programs are better when you compile them yourself
    (config.lib.nixGL.wrap noctalia)
    (config.lib.nixGL.wrap niri)
	(config.lib.nixGL.wrap noctalia-greeter)
    thunar
    htop
    (config.lib.nixGL.wrap zen-browser.packages.x86_64-linux.default)
    (config.lib.nixGL.wrap eclipse-mat)
    firefox
	wlroots
	zk

    zathura
    zathuraPkgs.zathura_pdf_mupdf
    zathuraPkgs.zathura_djvu

    foot
    (config.lib.nixGL.wrap kitty)
    (config.lib.nixGL.wrap ghostty)
    (config.lib.nixGL.wrap mpv)
    helix

    jetbrains-mono
    nerd-fonts.lilex

    # bruno-cli
    duckdb
    sqlite
    turso

    ripgrep
    fd
    jq

    pnpm
    gradle
    nodejs
    visualvm
    jdk21
    jre
    deno
    go
    ghc
    scala
  ];
  # written to ~/.config/environment.d, picked up by the whole session after re-login
  systemd.user.sessionVariables = {
    ZK_NOTEBOOK_DIR = "${config.home.homeDirectory}/Notes";
  };

  programs.home-manager.enable = true;
  home.stateVersion = "26.11";
}
