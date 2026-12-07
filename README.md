# UniVoyage

COMP 307 website project

## Local database setup

Import `db/univoyage.sql` into MySQL for a fresh unified setup. It creates a separate
`univoyage_merged` database containing the course-comparison tables, profile tables,
and one shared universities list with the 16 universities and course records from
`courses_list.txt`. It leaves existing `univoyage` and `course_comparison`
databases untouched. Do not import the two older SQL files separately for a new
setup.

Start the PHP server from the project folder:

```sh
php -S localhost:8000
```

The database connection defaults to host `localhost`, port `3306`, database
`univoyage_merged`, user `root`, and an empty password. If your local MySQL uses
different settings, set these environment variables before starting PHP.
On macOS/Linux:

```sh
export UNIVOYAGE_DB_HOST=localhost
export UNIVOYAGE_DB_PORT=3306
export UNIVOYAGE_DB_NAME=univoyage_merged
export UNIVOYAGE_DB_USER=root
export UNIVOYAGE_DB_PASSWORD=your-local-password
php -S localhost:8000
```

On Windows PowerShell:

```powershell
$env:UNIVOYAGE_DB_HOST = "localhost"
$env:UNIVOYAGE_DB_PORT = "3306"
$env:UNIVOYAGE_DB_NAME = "univoyage_merged"
$env:UNIVOYAGE_DB_USER = "root"
$env:UNIVOYAGE_DB_PASSWORD = ""
php -S localhost:8000
```

For phpMyAdmin, select **Import** and import `db/univoyage.sql`; the script creates
the database itself. If your MySQL root account has a password, set it in
`UNIVOYAGE_DB_PASSWORD` before starting PHP.

The included sample profile passwords are placeholders and cannot be used to sign
in. Register a new account to test sign-in.

Use your own local database credentials; do not commit passwords to the repository. If the connection still fails, check the PHP server terminal for the database error details.
