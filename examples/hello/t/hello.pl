
# Copyright (c) 2025-2026, PostgreSQL Global Development Group
use strict;
use warnings FATAL => 'all';
use PostgreSQL::Test::Utils;
use PostgreSQL::Test::Cluster;
use Test::More;

$PostgreSQL::Test::Cluster::test_pghost = '127.0.0.1';
$PostgreSQL::Test::Cluster::use_tcp = 1;

my $port = PostgreSQL::Test::Cluster::get_free_port();
my $node = PostgreSQL::Test::Cluster->new('node', port => $port);

$node->init;
$node->start;

$node->connect_ok(
	"host=127.0.0.1 port=$port",
	'Basic connection test',
	sql => "SELECT 'connect1_1'",
	expected_stdout => qr/connect1_1/);

$node->teardown_node;

done_testing();
