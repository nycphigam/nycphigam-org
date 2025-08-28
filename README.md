# nycphigam

## Quick Setup

Run the setup script to automatically install dependencies and configure the environment:

```bash
./setup.sh
```

This script will:
- Install pyenv and Python 3.11.6 (if needed)
- Install pipenv (if needed)
- Install project dependencies (if needed)
- Install PostgreSQL (if needed)
- Create the nycphigam database (if needed)
- Enter the pipenv shell

Run `./setup.sh` anytime to enter the development environment.

## Django Management

The `manage.py` script is Django's command-line utility for administrative tasks:

```bash
# Run database migrations
./manage.py migrate

# Start development server
./manage.py runserver

# Create superuser account
./manage.py createsuperuser

# Open Django shell
./manage.py shell
```

## Manual Setup (MacOS)

If you prefer manual installation:
- brew install pyenv
- pyenv install 3.11.6
- pip install pipenv
- pipenv install
- pipenv shell
- brew install postgresql
- createdb nycphigam
- ./manage.py migrate
- ./manage.py runserver

## Theme

Uses the Maxim Bootstrap theme: https://bootstrapmade.com/maxim-free-onepage-bootstrap-theme
