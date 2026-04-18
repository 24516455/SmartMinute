from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "SmartMinute"
    api_prefix: str = "/api"
    database_url: str = "mysql+pymysql://root:password@localhost:3306/smartminute"
    jwt_secret: str = "change-me-later"

    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8", case_sensitive=False)


settings = Settings()
