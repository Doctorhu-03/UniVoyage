# UniVoyage

COMP 307 website project

## Local database setup

Import `db/student_database.sql` into MySQL, then start the PHP server from the project folder:

```sh
php -S localhost:8000
```

The database connection defaults to host `localhost`, port `3306`, database `univoyage`, user `root`, and an empty password. If your local MySQL uses different settings, set these environment variables before starting PHP:

```sh
export UNIVOYAGE_DB_HOST=localhost
export UNIVOYAGE_DB_PORT=3306
export UNIVOYAGE_DB_NAME=univoyage
export UNIVOYAGE_DB_USER=root
export UNIVOYAGE_DB_PASSWORD=your-local-password
php -S localhost:8000
```

Use your own local database credentials; do not commit passwords to the repository. If the connection still fails, check the PHP server terminal for the database error details.
