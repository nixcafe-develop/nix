{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;
in
pkgs.mkShell {
  packages = with pkgs; [
    nixfmt
    deadnix
    statix
  ];

  inherit (gitHooks) shellHook;
  buildInputs = gitHooks.enabledPackages;
}
