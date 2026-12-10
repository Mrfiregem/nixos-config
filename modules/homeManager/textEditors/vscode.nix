{
  flake.modules.homeManager.vscodeEditor = { pkgs, lib, ... }: {
    programs.vscode = {
      enable = true;
      profiles.default = {
        extensions =
          with pkgs.vscode-extensions;
          [
            editorconfig.editorconfig
            esbenp.prettier-vscode
            yzhang.markdown-all-in-one
          ]
          ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
            {
              publisher = "ronnidc";
              name = "nunjucks";
              version = "1.0.2";
              hash = "sha256-7sNiehFv36z0VOh4Q38CGMMvGZpoWc6csR87R+PVgkk=";
            }
          ];

        userSettings =
          let
            prettier_filetypes = [
              "css"
              "html"
              "javascript"
              "markdown"
              "nunjucks"
              "typescript"
            ];
          in
          lib.mkMerge [
            {
              "chat.disableAIFeatures" = true;
              "terminal.integrated.suggest.enabled" = false;

              "emmet.includeLanguages" = {
                nunjucks = "html";
              };
            }
            (builtins.listToAttrs (
              map (ft: {
                name = "[${ft}]";
                value = {
                  "editor.defaultFormatter" = "esbenp.prettier-vscode";
                };
              }) prettier_filetypes
            ))
          ];
      };
    };
  };
}
