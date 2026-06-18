from devloop.config import get_database_settings, make_database_url
from devloop.health import get_health


def run() -> None:
    assert get_health() == {"status": "ok"}
    assert make_database_url(
        database="knowledge",
        user="fxyan",
        password="secret",
    ) == "postgresql+asyncpg://fxyan:secret@localhost:5432/knowledge"
    assert get_database_settings(
        environ={
            "DATABASE_NAME": "knowledge",
            "DATABASE_USER": "fxyan",
            "DATABASE_PASSWORD": "secret",
        }
    ).database_url == "postgresql+asyncpg://fxyan:secret@localhost:5432/knowledge"


if __name__ == "__main__":
    run()
