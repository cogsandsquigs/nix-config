{
    flake.modules.homeManager."develop/languages/markdown" =
        { pkgs, lib, ... }:
        let
            markdownlintTool = [
                {
                    lint-command = "markdownlint -s";
                    lint-stdin = true;
                    lint-formats = [
                        "%f:%l %m"
                        "%f:%l:%c %m"
                        "%f: %l: %m"
                    ];
                }
            ];

            efmConfig = builtins.toFile "efm-config.yaml" (
                lib.generators.toYAML { } {
                    version = 2;
                    root-markers = [
                        ".git/"
                        "package.json"
                    ];
                    lint-debounce = "1s";
                    languages = lib.genAttrs [ "markdown" ] (_: markdownlintTool);
                }
            );

        in
        {
            home.packages = with pkgs; [
                marksman
                markdown-oxide
                markdownlint-cli
                efm-langserver
                prettierd # Formatter
            ];

            programs.helix = {
                languages = {
                    language = [
                        {
                            name = "markdown";
                            auto-format = true;
                            formatter = {
                                command = "prettierd";
                                args = [ "%{buffer_name}" ];
                            };
                            language-servers = [
                                "marksman"
                                "markdown-oxide"
                                "efm-langserver-md"
                            ];
                        }
                    ];

                    language-server = {
                        marksman = {
                            cmd = [
                                "marksman"
                                "server"
                            ];
                            except-features = [ "format" ];
                        };

                        markdown-oxide = {
                            cmd = [ "markdown-oxide" ];
                            except-features = [ "format" ];
                        };

                        efm-langserver-md = {
                            cmd = [
                                "efm-langserver"
                                "-c"
                                "${efmConfig}"
                            ];
                            only-features = [ "diagnostics" ];

                        };
                    };
                };
            };
        };
}
