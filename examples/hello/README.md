# Hello

Simple extension with a hello function.

```zsh
nix develop .#xpg18
make
make install DESTDIR=temp_install prefix=/
export PG_TEST_INITDB_EXTRA_OPTS="--set 'extension_control_path=$PWD/temp_install/share/postgresql:\$system' --set 'dynamic_library_path=$PWD/temp_install/lib/postgresql:\$libdir'"
make installcheck DESTDIR=temp_install REGRESS_OPTS='--inputdir=test --temp-instance=temp'
```

```zsh
export TMPDIR=/tmp
export TMP=/tmp

nix develop .#xpg18
nix-shell -p ninja meson
meson setup -Dpkglibdir=/ -Dsharedir=/ build
meson compile -C build
meson install --destdir=./temp_install -C build
meson test -C build
```
