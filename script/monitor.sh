#!/bin/bash

# Linux server monitoring System 

echo "================================"
echo " LINUX SERVER MONITORING"
echo "================================"

echo "Monitoring system started!"

echo "project Name : Linux server monitoring system"
echo "operatiing system : ubuntu linux"

echo "================================="
echo "setup completed"
echo "=================================" 

# CPU Monitoring 

echo ""
echo "=========== CPU MONITORING ============="

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}')

echo "CPU Usage: ${CPU_USAGE}%"


echo "==================================="

#RAM Monitoring

echo ""
echo "=============================== RAM MONITORING================"

RAM_USAGE=$(free | awk '/Mem:/  {printf "%.1f", ($3/$2)*100}')

echo "RAM Usage: ${RAM_USAGE}%"

echo "====================================="

#Disk Monitoring

echo ""
echo "========= DISK MONITORING ================"

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')

echo "Disk usage: ${DISK_USAGE}"
echo "Free Disk Space: ${DISK_FREE}"

echo "============================================"

#Runing process monitioring 

echo ""
echo "========= RUNNING PROCESSES======"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

echo "=============================="

#System uptime monitoring 

echo ""

echo "==========SYSTEM UPTIME ======="

SYSTEM_UPTIME=$(uptime -p)

echo "system uptime : ${SYSTEM_UPTIME}"

echo "================================" 

#System warning alerts 

echo ""
echo "========== SYSTEM ALERTS ==========="

#CPU ALERT 

if awk "BEGIN {exit ! ($CPU_USAGE > 80)}" ; then 

   echo "WARNING : High CPU Usage !" 

else 

    echo "CPU status :Normal" 

fi 

#RAM ALERT 

if awk "BEGIN {exit !($RAM_USAGE > 80)}"; then

   echo "WARNING: High RAM Usage!" 

else 

    echo "RAM status : Normal" 

fi


#DISK ALAERT 

DISK_PERCENT=$(df / | awk 'NR==2 {gsub("%" , "" ,$5); print $5}')

if [ "$DISK_PERCENT" -gt 80 ]; then 

    echo "WARNING :High Disk usage !"

else 

     echo "Disk status: Normal"

fi 


echo "========================================"