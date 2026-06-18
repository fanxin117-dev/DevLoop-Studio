from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Mapping
from urllib.parse import quote


@dataclass(frozen=True)
class DatabaseSettings:
    database_url: str


def load_env_file(path: Path) -> dict[str, str]:
    values: dict[str, str] = {}
    if not path.exists():
        return values

    for line in path.read_text(encoding="utf-8").splitlines():
        stripped = line.strip()
        if not stripped or stripped.startswith("#") or "=" not in stripped:
            continue

        key, value = stripped.split("=", 1)
        values[key.strip()] = value.strip().strip('"').strip("'")

    return values


def make_database_url(
    *,
    database: str,
    user: str,
    password: str,
    host: str = "localhost",
    port: str = "5432",
) -> str:
    encoded_user = quote(user)
    encoded_password = quote(password)
    encoded_database = quote(database)
    return (
        "postgresql+asyncpg://"
        f"{encoded_user}:{encoded_password}@{host}:{port}/{encoded_database}"
    )


def get_database_settings(
    *,
    env_file: Path | None = None,
    environ: Mapping[str, str] | None = None,
) -> DatabaseSettings:
    backend_root = Path(__file__).resolve().parents[2]
    env_values = load_env_file(env_file or backend_root / ".env")
    merged = {**env_values, **(environ or {})}

    database_url = merged.get("DATABASE_URL")
    if database_url:
        return DatabaseSettings(database_url=database_url)

    required_keys = ("DATABASE_NAME", "DATABASE_USER", "DATABASE_PASSWORD")
    missing = [key for key in required_keys if not merged.get(key)]
    if missing:
        joined = ", ".join(missing)
        raise ValueError(f"Missing database settings: {joined}")

    return DatabaseSettings(
        database_url=make_database_url(
            database=merged["DATABASE_NAME"],
            user=merged["DATABASE_USER"],
            password=merged["DATABASE_PASSWORD"],
            host=merged.get("DATABASE_HOST", "localhost"),
            port=merged.get("DATABASE_PORT", "5432"),
        )
    )
