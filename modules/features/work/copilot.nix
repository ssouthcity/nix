{
  unfreePackages = [
    "copilot.vim"
    "github-copilot-cli"
  ];

  flake.modules.homeManager.work =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.github-copilot-cli ];

      programs.nixvim.plugins.copilot-vim = {
        enable = true;
        package = pkgs.vimPlugins.copilot-vim;
      };
    };
}
