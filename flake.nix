{
  description = "Advent of Code dev shells";

  inputs = {
    nixpkgs.url = "nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        toolchains = {
          ocaml = with pkgs.ocamlPackages; [
            ocaml
            dune_3
            ocaml-lsp
            ocamlformat
            utop
            core
            core_bench
            ppx_jane
          ];
          go = with pkgs; [ go gopls ];
          rust = with pkgs; [ cargo rustc rustfmt clippy rust-analyzer ];
          haskell = with pkgs; [ ghc haskell-language-server ];
          elixir = with pkgs.beamPackages; [ elixir ];
          gleam = [ pkgs.gleam ] ++ (with pkgs.beamPackages; [ erlang rebar3 ]);
          picat = with pkgs; [ picat ];
          python = with pkgs; [ python3 ];
        };
      in {
        devShells =
          builtins.mapAttrs (_: packages: pkgs.mkShell { inherit packages; }) toolchains
          // {
            default = pkgs.mkShell {
              packages = builtins.concatLists (builtins.attrValues toolchains);
            };
          };
      });
}
