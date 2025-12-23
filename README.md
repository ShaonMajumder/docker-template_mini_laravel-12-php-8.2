# Minimal Laravel 12 Docker Template (PHP 8.2)

This template is a minimal, competition-friendly Docker setup for Laravel 12
using PHP 8.2 and MySQL 8. It runs the built-in PHP server for simplicity.

## Files
- `Dockerfile` - PHP 8.2 CLI image with Composer and required extensions.
- `docker-compose.yml` - App + MySQL service definition.
- `scripts/start.sh` - Container entry script (in a separate folder).

## How to use
1) Copy this folder into a new Laravel project or use it as-is.
2) From `docker-template/` run:
   - `docker compose up --build`
3) Visit: http://localhost:8080

## Notes
- `start.sh` copies `.env.example` to `.env` if missing.
- `start.sh` runs `composer install` if `vendor/` does not exist.
- `php artisan key:generate --force` runs on container start.
- For DB migrations, run manually inside the container:
  - `docker compose exec app php artisan migrate`

## Environment
The compose file provides minimal DB defaults:
- DB host: `db`
- DB user: `laravel`
- DB pass: `laravel`
- DB name: `laravel`

Update those as needed for the competition environment.
