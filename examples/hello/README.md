# Hello

Simple extension with a hello function.

```zsh
nix develop .#xpg18
make
make install DESTDIR=temp_install prefix=/
echo "extension_control_path='$PWD/temp_install/share/postgresql:\$system'" > ./temp_install/temp_config
echo "dynamic_library_path='$PWD/temp_install/lib/postgresql:\$libdir'" >> ./temp_install/temp_config
make installcheck DESTDIR=temp_install REGRESS_OPTS='--inputdir=test --temp-instance=temp --temp-config=./temp_install/temp_config'
```
