source_dir="/home/user/documentos"
backup_dir="/home/user/backups"

date=$(date +%Y%m%d_%H%M%S)

tar -czf $backup_dir/backup_$date.tar.gz $source_dir

echo "Backup creado correctamente"