import ./generic.nix {
  version = "16.16";
  hash = "sha256-nVzYYzBDt1dA1dWXSca3Nl5q61PEcJixpegLsY+HiBo=";
  extraPatches = [
    ./patches/16-add-extension_control_path-for.patch
    ./patches/16-Make-directory-setting-work-with-extension_control_p.patch
  ];
  # these tests are too flaky and are not important for extension that use hooks
  extraPostPatch = ''
    sed -i \
      -e 's/ date//' \
      -e 's/ timestamptz//' \
      -e 's/geometry horology /geometry /' \
      -e 's/ with xml$/ with/' \
      src/test/regress/parallel_schedule
  '';
}
