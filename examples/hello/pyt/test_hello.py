import pytest
import libpq


def test_addition(create_pg):
    node1 = create_pg("node1", hostaddr='127.0.0.1')
    assert node1.sql("SELECT $1 + $2", 40, 2) == 42

    with pytest.raises(libpq.errors.LibpqError):
        node1.sql_oneshot(query=";", options="-c timezone=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX0")

