subnet="192.168.1"

for ip in {1..254}; do
(
    ping -c 1 -W 1 $subnet.$ip > /dev/null &&
    echo "$subnet.$ip está activo"
) &
done

wait