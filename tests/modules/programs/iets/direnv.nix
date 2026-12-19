{ config, pkgs, ... }:
let
  package = config.lib.test.mkStubPackage {
    name = "iets";
    buildScript = ''
      mkdir -p $out/bin
      touch $out/bin/iets
      chmod +x $out/bin/iets
    '';
  };
  expected = pkgs.writeText "iets-direnvrc-expected" (
    builtins.replaceStrings [ "@iets@" ] [ "${package}/bin/iets" ] (
      builtins.readFile ./expected-direnvrc
    )
  );
in
{
  programs.direnv = {
    enable = true;
    stdlib = "export HM_IETS_TEST_STDLIB=preserved";
  };

  programs.iets = {
    enable = true;
    inherit package;
    direnv.enable = true;
  };

  nmt.script = ''
    assertFileExists home-path/bin/iets
    assertFileContent home-files/.config/direnv/direnvrc ${expected}
    assertPathNotExists "$TESTED/home-files/.config/direnv/lib/hm-nix-direnv.sh"
  '';
}
