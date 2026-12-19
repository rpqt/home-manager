{
  time = "2026-12-19T20:30:48+00:00";
  condition = true;
  message = ''
    A new module `programs.iets` is available for installing
    [iets](https://github.com/numtide/iets), a fast Nix evaluator and
    remote-build client.

    Set `programs.iets.direnv.enable` together with `programs.direnv.enable`
    to replace direnv's `use_nix` and `use_flake` functions with iets.
  '';
}
