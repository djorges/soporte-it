LOG="/var/log/auth.log"
MAX_ATTEMPTS=5

grep "Failed password" "$LOG" \
    # Extract the IP address from the log line(columns)
    | awk '{print $(NF-3)}' \ 
    | sort \
    | uniq -c \
    # Check if the count of failed attempts exceeds the threshold
    | while read count ip; do

        if [ "$count" -ge "$MAX_ATTEMPTS" ]; then
            # Block the IP address using iptables
            iptables -A INPUT -s "$ip" -j DROP
            # Log the blocking action
            echo "$(date): Blocked $ip after $count failed attempts" \
                >> /var/log/ssh_blocker.log
        fi

    done
