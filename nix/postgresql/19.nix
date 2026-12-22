import ./generic.nix {
  version = "19.0";
  hash = "sha256-qJ/XDvutagjH2+2NSHLjrzAXDZ5cqdx5BlI76VtOaS0=";
  extraPatchesUrl = {
    pytest-1 = {
      url = "https://www.postgresql.org/message-id/attachment/212016/v6-0004-Add-support-for-pytest-test-suites.patch";
      hash = "sha256-U5/lZRD6Sq9iGHTS4zssjZ8/B7XgJNSICJtLfwAcWUk=";
    };
    pytest-2 = {
      url = "https://www.postgresql.org/message-id/attachment/212017/v6-0005-Add-pytest-infrastructure-to-interact-with-Postgr.patch";
      hash = "sha256-CD/yLxsoQTRoMXopDn4jJ8AxU1AW4APsTMOdnrPctaY=";
    };
  };
  muslPatches = {
    dont-use-locale-a = {
      url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
      hash = "sha256-6zjz3OpMx4qTETdezwZxSJPPdOvhCNu9nXvAaU9SwH8=";
    };
  };
}
