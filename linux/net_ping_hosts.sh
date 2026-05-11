hosts=("8.8.8.8" "1.1.1.1" "google.com")

for host in "${hosts[@]}"
do
    ping -c 1 $host > /dev/null

    if [ $? -eq 0 ]; then
        echo "$host OK"
    else
        echo "$host SIN RESPUESTA"
    fi
done