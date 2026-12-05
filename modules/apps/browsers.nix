{
    flake.modules.homeManager."apps/browsers" = { pkgs, ... }: {
        home.packages =
            with pkgs;
            (if pkgs.stdenv.hostPlatform.isLinux then [ ungoogled-chromium ] else [ ]);
    };

    flake.modules.darwin."apps/browsers" = {
        homebrew.casks = [
            "firefox"
            "ungoogled-chromium"
        ];
    };
}
