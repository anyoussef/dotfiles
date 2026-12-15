# Baseline system packages, fonts, shell
{ pkgs, ... }: {
  documentation.enable = false;

  programs.zsh.enable = true;

  environment.systemPackages = with pkgs; [
    coreutils
  ];

  # environment.variables.MANPATH = "/usr/share/man:/Library/Developer/CommandLineTools/usr/share/man:/run/current-system/sw/share/man:";
  environment.variables.MANPATH = "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/share/man:/Library/Developer/CommandLineTools/usr/share/man:/usr/share/man:/run/current-system/sw/share/man:";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
