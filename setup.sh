#!/bin/bash

# Install pyenv if not exists
if ! command -v pyenv &>/dev/null; then
	brew install pyenv
fi

# Install Python 3.11.6
pyenv install -s 3.11.6

# Install pipenv if not exists
if ! command -v pipenv &>/dev/null; then
	pip install pipenv
fi

# Install dependencies if Pipfile.lock doesn't exist
if [ ! -f "Pipfile.lock" ]; then
	pipenv install
fi

# Install postgres if not exists
if ! command -v postgres &>/dev/null; then
	brew install postgresql
fi

# Create database if it doesn't exist
if ! psql -lqt | cut -d \| -f 1 | grep -qw nycphigam; then
	createdb nycphigam
fi

pipenv shell
