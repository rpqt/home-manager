{ config, ... }:
{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = false;
  };

  programs.iets = {
    enable = true;
    package = config.lib.test.mkStubPackage {
      name = "iets";
      buildScript = ''
        mkdir -p $out/bin
        touch $out/bin/iets
        chmod +x $out/bin/iets
      '';
    };
  };

  nmt.script = ''
    assertFileExists home-path/bin/iets
    assertPathNotExists "$TESTED/home-files/.config/direnv/direnvrc"
  '';
}
