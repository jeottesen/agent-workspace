"""An example module: replace it with your own code, and keep its test as a pattern."""


def greet(name: str) -> str:
    """Return a friendly greeting for `name`; a blank name gets a greeting for everyone."""
    name = name.strip()
    if not name:
        return "Hello, everyone!"
    return f"Hello, {name}!"
