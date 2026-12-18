{
  description = "Yolsh Neovim Config";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  inputs.vim-tpipeline = {
    url = "github:vimpostor/vim-tpipeline";
    flake = false;
  };

  outputs = {
    nixpkgs,
    vim-tpipeline,
    ...
  }: let
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f (import nixpkgs {inherit system;}));
  in {
    packages = forAllSystems (
      pkgs: let
        plugins = with pkgs.vimPlugins;
          [
            # colorscheme
            gruvbox-nvim

            # lsp, lint, format
            nvim-lspconfig
            fidget-nvim
            nvim-treesitter
            blink-cmp
            lazydev-nvim
            conform-nvim
            nvim-lint

            # status line
            lualine-nvim
            nvim-navic

            # navigation
            telescope-nvim
            plenary-nvim
            telescope-ui-select-nvim
            harpoon2
            flash-nvim

            # git
            gitsigns-nvim
            lazygit-nvim

            # convenience
            mini-nvim
            remember-nvim

            # misc
            render-markdown-nvim
          ]
          ++ [
            (pkgs.stdenv.mkDerivation {
              pname = "vim-tpipeline";
              version = "1.2";
              src = vim-tpipeline;

              installPhase = ''
                mkdir -p $out
                cp -r $src/* $out/
              '';
            })
          ];

        packages = with pkgs; [
          lua-language-server
          stylua
          alejandra
          nixd

          tree-sitter
          gcc
          lazygit
        ];

        pluginRuntime = pkgs.runCommand "nvim-plugins" {} ''
          mkdir -p $out/pack/nix/start

          ${pkgs.lib.concatStringsSep "\n" (
            pkgs.lib.imap0 (i: plugin: ''
              ln -s ${plugin} $out/pack/nix/start/plugin-${toString i}
            '')
            plugins
          )}
        '';
      in {
        default = pkgs.writeShellScriptBin "nvim" ''
                export CONFIG_ROOT=${./src}
                
          		export PATH="${pkgs.lib.makeBinPath packages}:$PATH"

          		exec ${pkgs.neovim-unwrapped}/bin/nvim \
          		--cmd "set packpath^=${pluginRuntime}" \
          		--cmd "set runtimepath^=$CONFIG_ROOT" \
          		--cmd "source $CONFIG_ROOT/init.lua" "$@" 
        '';
      }
    );
  };
}
