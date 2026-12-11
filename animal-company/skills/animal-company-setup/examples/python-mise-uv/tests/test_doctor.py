"""Tests for scripts/doctor.py, with a fake command runner so nothing is really installed."""

import sys

from doctor import Step, doctor, main, run_quietly

GOOD = Step("good", ["check-good"], ["fix-good"])
BROKEN = Step("broken", ["check-broken"], ["fix-broken"])


def fake_runner(working, log):
    """A runner where the commands in `working` succeed; every command run is logged."""

    def run(command, expect):
        log.append(command[0])
        return command[0] in working

    return run


def test_reports_ok_when_every_check_passes(capsys):
    log = []
    assert doctor([GOOD], fix=False, run=fake_runner({"check-good"}, log)) == 0
    assert log == ["check-good"]
    assert capsys.readouterr().out.startswith("ok")


def test_without_fix_only_reports_the_problem(capsys):
    log = []
    assert doctor([BROKEN], fix=False, run=fake_runner(set(), log)) == 1
    assert log == ["check-broken"]
    assert "PROBLEM  broken (fix: fix-broken)" in capsys.readouterr().out


def test_fix_repairs_and_checks_again(capsys):
    fixed = set()
    log = []

    def run(command, expect):
        log.append(command[0])
        if command[0] == "fix-broken":
            fixed.add("check-broken")
            return True
        return command[0] in fixed

    assert doctor([BROKEN], fix=True, run=run) == 0
    assert log == ["check-broken", "fix-broken", "check-broken"]
    assert capsys.readouterr().out.startswith("FIXED")


def test_a_fix_that_does_not_help_is_still_a_problem():
    log = []
    run = fake_runner({"fix-broken"}, log)
    assert doctor([BROKEN, GOOD], fix=True, run=run) == 2


def test_rejects_unknown_options(capsys):
    assert main(["--fx"]) == 2
    assert "unknown option" in capsys.readouterr().out


def python(code):
    """A command that runs a line of Python, so these tests need no other program."""
    return [sys.executable, "-c", code]


def test_a_command_that_succeeds_passes():
    assert run_quietly(python("pass"))


def test_a_command_that_fails_does_not_pass():
    assert not run_quietly(python("raise SystemExit(1)"))


def test_a_missing_program_does_not_pass():
    assert not run_quietly(["no-such-program-anywhere"])


def test_expected_output_must_match():
    assert run_quietly(python("print('.githooks')"), ".githooks")
    assert not run_quietly(python("print('elsewhere')"), ".githooks")
    assert not run_quietly(python("print('node')"), "")
