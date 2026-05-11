
service="apache2"

systemctl is-active --quiet $service

if [ $? -ne 0 ]; then
    echo "Servicio caído. Reiniciando..."
    sudo systemctl restart $service
else
    echo "Servicio funcionando"
fi