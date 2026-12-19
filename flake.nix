{
  description = "Emacs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem =
        { pkgs, ... }:
        let
          emacs = (pkgs.emacsPackagesFor pkgs.emacs-pgtk).emacsWithPackages (
            epkgs: [
              epkgs.meow
              epkgs.ddskk
            ]
          );
        in
        {
          packages.default = pkgs.symlinkJoin {
            name = "emacs";
            paths = [ emacs ];
            nativeBuildInputs = [ pkgs.makeWrapper ];
            postBuild = ''
              wrapProgram $out/bin/emacs \
                --add-flags "--init-directory=${./configs}" \
                --set-default SKK_LARGE_JISYO ${pkgs.skkDictionaries.l}/share/skk/SKK-JISYO.L
            '';
            meta.mainProgram = "emacs";
          };
          formatter = pkgs.nixfmt;
        };
    };
}
