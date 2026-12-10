
# Database Backup

## Database
SQLite

## Database file
clinic.db

## Backup command

python -c "import shutil; shutil.copy2('clinic.db', 'database/backup/clinic_backup.db')"
```

## Restore command

python -c "import shutil; shutil.copy2('database/backup/clinic_backup.db', 'clinic.db')"

Always create a backup before making database changes.
