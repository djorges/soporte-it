# ./show_open_ports.sh 192.168.1.10

host=$1

for port in {20..1024}
do
    timeout 1 bash -c "echo >/dev/tcp/$host/$port" 2>/dev/null

    if [ $? -eq 0 ]; then
        echo "Puerto abierto: $port"
    fi
done