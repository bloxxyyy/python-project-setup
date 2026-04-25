from common.utils import get_greeting


def test_get_greeting():
    """Test that get_greeting returns the expected string."""
    assert get_greeting() == "Hello from common lib!"
