{
    flake.modules.homeManager."apps/app-cleaner" = { pkgs, ... }: {
        home.packages = with pkgs; [ appcleaner ];
    };
}
