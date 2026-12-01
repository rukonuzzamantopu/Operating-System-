#!/bin/bash
echo -n "Enter the total memory available (in Bytes) -- "
read total_memory
free_memory=$total_memory
count=0
choice="y"
while [ "$choice" == "y" ]
do
    count=$((count+1))
    echo -n "Enter memory required for process $count (in Bytes) -- "
    read size[$count]
    if [ ${size[$count]} -le $free_memory ]
    then
        echo "Memory is allocated for Process $count"
        free_memory=$((free_memory-size[$count]))
        echo -n "Do you want to continue(y/n): "
        read choice
    else
        echo "Memory is Full"
        count=$((count-1))
        break
    fi
done
echo "Total Memory Available -- $total_memory"
echo -e "PROCESS\t\tMEMORY ALLOCATED"
for ((i=1; i<=count; i++))
do
    echo -e "$i\t\t${size[$i]}"
done
echo "Total Memory Allocated is $((total_memory-free_memory))"
echo "Total External Fragmentation is $free_memory"