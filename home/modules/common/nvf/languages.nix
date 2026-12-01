{
  programs.nvf.settings.vim = {
    lsp = {
      enable = true;
      formatOnSave = true;
      lspkind.enable = true; # Shows that a complete option might be a function or a module...
      lspsaga = {
        enable = true; # Code action, hover doc, signature help, preview definition, ...
        setupOpts = {
          lightbulb.enable = false; # Remove the lightbulb icon
        };
      };
      trouble.enable = true; # Window to search through errors and warnings.
      lspSignature.enable = false; # Shows a method signature, i.e. which arguments it takes etc.
      mappings = {
        codeAction = null;
        hover = null;
        openDiagnosticFloat = null;
      };
      servers.nixd.settings.nixd = {
        options = {
          nixos.expr = ''(builtins.getFlake "/home/samuel/nix-config").nixosConfigurations.desktop.options'';
          home-manager.expr = ''(builtins.getFlake "/home/samuel/nix-config").nixosConfigurations.desktop.options.home-manager.users.type.getSubOptions []'';
        };
      };
    };

    languages = {
      enableFormat = true;
      enableTreesitter = true;
      enableExtraDiagnostics = true;

      nix = {
        enable = true;
        lsp.servers = ["nixd"];
      };

      python = {
        enable = true;
        lsp.servers = ["pyright"]; # Default: basedpyright
      };

      typst.enable = true;

      markdown = {
        enable = true;
        extensions = {
          render-markdown-nvim.enable = true;
        };
      };

      clang = {
        enable = true;
        format.enable = true;
      };
      css.enable = true;
      # haskell.enable = true;
      java.enable = true;
      lua.enable = true;
      make.enable = true;
      rust.enable = true;
      scala.enable = true;
    };
  };
}
