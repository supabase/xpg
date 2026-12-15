{
  pkgs,
  postgres,
}:
pkgs.mkShell {
  buildInputs = [
    postgres
  ];
}
