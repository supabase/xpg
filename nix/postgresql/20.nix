import ./generic.nix {
  version = "20dev";
  hash = "sha256-cs3Ec1luqsakdC4hFZZkFdC/gsH1E1AlgzqjawDSes8=";
  git_rev = "0035d0116fef964aa722397200209f050f0194f8";
  muslPatches = {
    dont-use-locale-a = {
      url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
      hash = "sha256-6zjz3OpMx4qTETdezwZxSJPPdOvhCNu9nXvAaU9SwH8=";
    };
  };
}

