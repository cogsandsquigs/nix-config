{
    flake.modules.homeManager."apps/video" = { pkgs, ... }: {
        home.packages =
            with pkgs;
            [ yt-dlp ]
            # Macos is `vlc-bin` (repkg. from vlc website)
            ++ (if pkgs.stdenv.hostPlatform.isLinux then [ vlc ] else [ vlc-bin ]);
    };
}
