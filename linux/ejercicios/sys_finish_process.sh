# ./sys_finish_process.sh firefox
process=$1

pids=$(pgrep $process)

if [ -z "$pids" ]; then
    echo "Proceso no encontrado"
else
    echo "Finalizando procesos..."
    kill -9 $pids
fi