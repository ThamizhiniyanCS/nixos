{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    obsidian
  ];

  programs = {
    vscode = {
      enable = true;
      package = pkgs.vscodium;
      extensions = with pkgs.vscode-extensions; [
        # Appearance
        pkief.material-icon-theme
        oderwat.indent-rainbow

        # Editing and code quality
        esbenp.prettier-vscode
        usernamehw.errorlens
        aaron-bond.better-comments

        # Web development
        astro-build.astro-vscode
        bradlc.vscode-tailwindcss
        dbaeumer.vscode-eslint
        unifiedjs.vscode-mdx
        ritwickdey.liveserver
        wix.vscode-import-cost

        # Python
        ms-python.python
        ms-python.black-formatter
        charliermarsh.ruff
        ms-toolsai.jupyter

        # Rust and TOML
        rust-lang.rust-analyzer
        tamasfe.even-better-toml

        # Dart and Flutter
        dart-code.dart-code
        dart-code.flutter

        # Nix and environments
        jnoortheen.nix-ide
        mkhl.direnv

        # Git
        donjayamanne.githistory

        # Markdown
        shd101wyy.markdown-preview-enhanced
      ];
    };

    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
    };
  };
}
