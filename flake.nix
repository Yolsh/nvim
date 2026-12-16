{
  description = "Yolsh Neovim Config";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = {nixpkgs, ...}: let
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f (import nixpkgs {inherit system;}));
  in {
    packages = forAllSystems (
      pkgs: let
        plugins = with pkgs.vimPlugins; [
          gruvbox-nvim

          nvim-lspconfig
          blink-cmp
          nvim-treesitter
          lazydev-nvim
          conform-nvim
          nvim-lint

          lualine-nvim
          nvim-navic
          # vim-tpipeline

          telescope-nvim
          plenary-nvim
          telescope-ui-select-nvim
          harpoon2

          gitsigns-nvim
          lazygit-nvim

          mini-nvim
          remember-nvim

          render-markdown-nvim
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
                          export CONFIG_ROOT=${./config}
                
                    		export PATH="${pkgs.lib.makeBinPath packages}:$PATH"

                    		exec ${pkgs.neovim-unwrapped}/bin/nvim \
                    		--cmd "set packpath^=${pluginRuntime}" \
          				--cmd "set packpath^=${./vim-tpipeline}" \
                    		--cmd "set runtimepath^=$CONFIG_ROOT" \
                    		--cmd "source $CONFIG_ROOT/init.lua" "$@" 
        '';
      }
    );
  };
}
