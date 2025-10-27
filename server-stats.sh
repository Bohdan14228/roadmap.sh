!/bin/bash

line_edit() {
    local line=$1
    local column=$2
    echo "$line" | awk -v col="$column" '{print $col}' | sed 's/,/./'
}

cpu_line=$(top -bn1 | grep "Cpu(s)")
idle=$(line_edit "$cpu_line" 8)
usage=$(echo "100 - $idle" | bc)
echo -e "Total CPU usage: ${usage}%\n"

memory_line=$(free | grep "Mem")
free_mem=$(line_edit "$memory_line" 3)
usage_mem=$(line_edit "$memory_line" 4)
total_mem=$(line_edit "$memory_line" 2)
echo -e "Free memory: $(echo "scale=2; $free_mem * 100 / $total_mem" | bc)%"
echo -e "Used memory: $(echo "scale=2; $usage_mem * 100 / $total_mem" | bc)%\n"

disk_line=$(df | grep ubuntu--lv)
usage_disk=$(line_edit "$disk_line" 5)
avail_disk=$(line_edit "$disk_line" 4)
size_disk=$(line_edit "$disk_line" 2)
echo -e "Disk avail: $(echo "scale=2; $avail_disk * 100 / $size_disk" | bc)%"
echo -e "Disk usage: ${usage_disk}\n"

top_5_proc=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6)
echo -e "Top 5 processes by CPU usage\n ${top_5_proc}\n"

top_5_mem=$(ps -eo pid,comm,%mem --sort=-%mem | head -n 6)
echo -e "Top 5 processes by CPU usage\n ${top_5_mem}\n"

name_os=$(cat /etc/os-release | head -n 1 | awk -F '"' '{print $2}')
echo -e "Name OS: ${name_os}\n"

uptime=$(uptime | awk '{print $1}')
echo -e "Uptime: ${uptime}\n"

load_average=$(uptime | awk '{print $8,$9,$10}')
echo -e "Load Average: ${load_average}\n"

log_user=$(last | head -n 5)
echo -e "Logged in users:\n ${log_user}\n"

faild_pass=$(grep "Failed password" /var/log/auth.log)
echo -e "Faild Login\n ${faild_pass}"