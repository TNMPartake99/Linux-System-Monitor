#!/usr/bin/env bash

cpu_usage() {
	cpu_usage=$(top -bn1 | grep "Cpu(s)" | sed 's/.*, *\([0-9.]*\)%* id.*/\1/' | awk '{printf "%.1f%%", 100 - $1}')
	echo "CPU Usage: $cpu_usage"
}

disk_usage() {
	disk_usage=$(df -h / | awk 'NR==2{print $5}')
	echo "Disk Usage: $disk_usage"
}

memory_usage() {
	read -r mem_total mem_used < <(free -m | awk '/^Mem:/{print $2, $3}')
	if [[ -n "$mem_total" && "$mem_total" -gt 0 ]]; then
		memory_usage=$(awk "BEGIN {printf \"%.1f%%\", ${mem_used}/${mem_total}*100}")
	else
		memory_usage="N/A"
	fi
	echo "Memory Usage: $memory_usage"
}

system_uptime() {
	uptime_seconds=$(awk '{print int($1)}' /proc/uptime)
	uptime_days=$((uptime_seconds / 86400))
	uptime_hours=$((uptime_seconds % 86400 / 3600))
	uptime_mins=$((uptime_seconds % 3600 / 60))
	echo "System Uptime: ${uptime_days} days, ${uptime_hours} hours, ${uptime_mins} minutes"
}

metrics_display() {
	echo "******* System Stats *******"
	cpu_usage
	disk_usage
	memory_usage
	system_uptime
}

for i in {1..5}; do
	clear
	metrics_display
	sleep 5
done
