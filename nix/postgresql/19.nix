import ./generic.nix {
  version = "19.0";
  hash = "sha256-qJ/XDvutagjH2+2NSHLjrzAXDZ5cqdx5BlI76VtOaS0=";
  extraPatches = [
    ./patches/python/v6-0004-Add-support-for-pytest-test-suites.patch
    ./patches/python/v6-0005-Add-pytest-infrastructure-to-interact-with-Postgr.patch
  ];
  muslPatches = {
    dont-use-locale-a = {
      url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
      hash = "sha256-6zjz3OpMx4qTETdezwZxSJPPdOvhCNu9nXvAaU9SwH8=";
    };
  };
}
