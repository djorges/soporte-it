echo "===== USO DEL SISTEMA ====="

cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
ram=$(free -m | awk '/Mem:/ {print $3 "MB / " $2 "MB"}')

echo "CPU usada: $cpu%"
echo "RAM usada: $ram"