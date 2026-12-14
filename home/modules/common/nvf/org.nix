{pkgs, ...}: {
  programs.nvf.settings.vim = {
    notes.orgmode = {
      enable = true;
      treesitter.enable = true;
      setupOpts = {
        org_agenda_files = [
          "~/Documents/org/*"
          "~/my-orgs/**/*"
        ];

        org_todo_keywords = [
          "TODO(t)"
          "IN-PROGRESS(i)"
          "WAITING(w)"
          "|"
          "DONE(d)"
          "CANCELLED(c)"
        ];

        org_capture_templates = {
          p = {
            description = "Personal task";
            template = "* TODO %?";
            target = "~/Documents/org/personal.org";
          };

          w = {
            description = "Work task";
            template = "* TODO %?";
            target = "~/Documents/org/work.org";
          };
        };

        # Visual style
        org_hide_leading_stars = true;
        org_ellipsis = "…";
        org_startup_indented = true;
        org_adapt_indentation = true;
        # org_hide_emphasis_markers = true;

        org_todo_keyword_faces = {
          TODO = ":foreground #E06C75 :weight bold";
          IN-PROGRESS = ":foreground #61AFEF :weight bold";
          WAITING = ":foreground #E5C07B :weight bold";
          DONE = ":foreground #98C379 :weight bold";
          CANCELLED = ":foreground #858B98 :weight bold";
        };
      };
    };
    extraPlugins = {
      org-bullets = {
        package = pkgs.vimUtils.buildVimPlugin {
          pname = "org-bullets";
          version = "unstable-2026-12-14";

          src = pkgs.fetchFromGitHub {
            owner = "nvim-orgmode";
            repo = "org-bullets.nvim";
            rev = "master";
            hash = "sha256-Tgeqr/Zd1hJXXaln4XWGS5aZqypnpfNxgO/+pQVk7jg=";
          };
        };

        setup = ''
          require("org-bullets").setup()
        '';
      };
    };
  };
}
