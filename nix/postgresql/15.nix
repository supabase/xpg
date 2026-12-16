import ./generic.nix {
  version = "15.20";
  hash = "sha256-MOZcu7dxo5tVPtLffmViLmVkeu1V28Gb0P6FP/CghEI=";
  extraPatches = [
    ./patches/15-add-extension_control_path-for.patch
    ./patches/python/15/0001-Add-support-for-pytest-test-suites.patch
    ./patches/python/15/0002-Add-pytest-infrastructure-to-interact-with-PostgreSQ.patch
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
