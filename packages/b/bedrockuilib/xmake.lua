package("bedrockuilib")
    set_homepage("https://github.com/neverforward/BedrockUILib")
    set_description("Client UI library: screens, panels and HUD elements built on the game's own UI stack.")
    set_license("MIT")

    add_urls("https://github.com/neverforward/BedrockUILib.git", {alias = "git"})
    add_versions("git:26.60.1", "579935015c1d2e2d36b4a5fb8d2b389342958aa8")
    add_versions("git:26.60.2", "51085e256b42bce14eebc16fdf408f9c1e2788f1")

    add_configs("target_type", {default = "client", values = {"client"}})

    on_install(function (package)
        -- The library stamps its version into a generated header; the package
        -- version is the same string a release reports.
        os.setenv("BUL_VERSION", package:version_str())
        import("package.tools.xmake").install(package, {"--target_type=client"})

        -- The library's headers are included as `bul/*.h`, but xmake's default
        -- header install flattens `src/**`, so lay the two source trees and the
        -- generated version header out again under include/bul.
        local inc = package:installdir("include")
        os.cp("src/bul", inc)
        os.cp("src-client/bul", inc)
        os.cp("build/generated/bul/Version.h", path.join(inc, "bul", "Version.h"))
    end)
