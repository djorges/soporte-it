directory="/var/log"
days=30

find $directory -type f -mtime +$days -delete

echo "Archivos antiguos eliminados"