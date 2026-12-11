"""Tests for hello.py. Each test checks one behaviour and says which in its name."""

from hello import greet


def test_greets_by_name():
    assert greet("Sam") == "Hello, Sam!"


def test_ignores_spaces_around_the_name():
    assert greet("  Sam  ") == "Hello, Sam!"


def test_blank_name_greets_everyone():
    assert greet("   ") == "Hello, everyone!"
