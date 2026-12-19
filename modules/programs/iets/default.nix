{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.iets;

  direnvrc = builtins.replaceStrings [ "@iets@" ] [ (lib.getExe cfg.package) ] (
    builtins.readFile ./direnvrc
  );
in
{
  meta.maintainers = with lib.maintainers; [
    rpqt
  ];

  options.programs.iets = {
    enable = lib.mkEnableOption "iets, a fast Nix evaluator and remote-build client";

    package = lib.mkPackageOption pkgs "iets" { };

    direnv.enable =
      lib.mkEnableOption ''
        integration with direnv, replacing `use_nix` and `use_flake` with iets
      ''
      // {
        extraDescription = ''
          This requires {option}`programs.direnv.enable` to be set. The
          {option}`programs.direnv.nix-direnv.enable` option is disabled by default,
          but the iets hook takes precedence if nix-direnv is explicitly kept enabled.

          `use_nix` uses iets's classic `nix-shell` mode. `use_flake` accepts one
          local, locked flake reference with an optional fragment.
        '';
      };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    programs.direnv = lib.mkIf (cfg.direnv.enable && config.programs.direnv.enable) {
      nix-direnv.enable = lib.mkDefault false;
      stdlib = lib.mkAfter direnvrc;
    };

    warnings = lib.optional (cfg.direnv.enable && !config.programs.direnv.enable) ''
      `programs.iets.direnv.enable` does nothing while `programs.direnv.enable` is false.
    '';
  };
}
