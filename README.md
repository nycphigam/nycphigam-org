# nycphigam


# Running locally

On MacOS (rough install directions):
- brew install pyenv
- pyenv install 3.11.6
- (in the folder since .python-version will make pyenv use the right one) pip install pipenv
- pipenv install (this will make a virtualenv in some dot directory in your home dir)
- pipenv shell (this will enter the virtualenvironment in your current shell instance)
- brew install <some version of postgres>
- createdb nycphigam
- ./manage.py migrate
- ./manage.py runserver


# Theme it uses

https://bootstrapmade.com/maxim-free-onepage-bootstrap-theme
