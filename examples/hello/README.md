# Hello

Simple extension with a hello function.

```
nix develop .
make
make install DESTDIR=temp_install prefix=/
export PG_TEST_INITDB_EXTRA_OPTS="--set 'extension_control_path=$PWD/temp_install/share/postgresql:\$system' --set 'dynamic_library_path=$PWD/temp_install/lib/postgresql:\$libdir'"
make installcheck DESTDIR=temp_install REGRESS_OPTS='--inputdir=test --temp-instance=temp'
```
