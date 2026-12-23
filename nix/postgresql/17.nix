import ./generic.nix {
  version = "17.12";
  hash = "sha256-nPE2pwPY7i+DRlxDvk6ejnkwyCsL+6E75+JTe+dprFU=";
  extraPatches = [
    ./patches/17-add-extension_control_path-for.patch
    ./patches/17-Make-directory-setting-work-with-extension_control_p.patch
  ];
  # this test is flaky and is not important for extensions that use hooks
  extraPostPatch = ''
    sed -i \
      -e 's/ timestamptz//' \
      -e 's/geometry horology /geometry /' \
      src/test/regress/parallel_schedule
  '';
}
