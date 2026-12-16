project('hello', ['c'])

pg_config = find_program('pg_config')

bindir = run_command(pg_config, '--bindir', check: true).stdout().strip()
cppflags = run_command(pg_config, '--cppflags', check: true).stdout().strip().split()
sharedir = get_option('sharedir')
if sharedir == ''
  sharedir = run_command(pg_config, '--sharedir', check: true).stdout().strip()
endif

includedir_server = run_command(pg_config, '--includedir-server', check: true).stdout().strip()


pkglibdir = get_option('pkglibdir')
if pkglibdir == ''
  pkglibdir = run_command(pg_config, '--pkglibdir', check: true).stdout().strip()
endif

shared_module('hello', 'src/hello.c',
              include_directories: [includedir_server],
              c_args: cppflags,
              install: true,
              install_dir: pkglibdir,
              name_prefix: '',
             )

install_data('hello.control',
             'sql/hello--0.1.sql',
             install_dir: sharedir / 'extension',
            )


pg_regress = find_program('pg_regress',
                          dirs: [bindir / '../lib/pgxs/src/test/regress']
                         )

regress_tests = ['init']

test('regress',
     pg_regress,
     env: ['PG_TEST_INITDB_EXTRA_OPTS=--set \'extension_control_path='+meson.current_build_dir()+'/temp_install:$system\' --set \'dynamic_library_path='+meson.current_build_dir()+'/temp_install:$libdir\' --set \'unix_socket_directories=/tmp\''],
     args: ['--bindir', bindir,
            '--inputdir', meson.current_source_dir() / 'test',
            '--temp-instance=temp',
           ] + regress_tests,
)
