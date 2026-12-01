#!/bin/bash
blockSize=()
processSize=()
allocated=()
read -p "How many blocks? " totalBlocks
for ((i=1; i<=totalBlocks; i++))
do
    read -p "Block $i capacity: " blockSize[i]
    allocated[i]=0
done
read -p "How many processes? " totalProcesses
for ((i=1; i<=totalProcesses; i++))
do
    read -p "Process $i memory requirement: " processSize[i]
done
totalFrag=0
echo
echo -e "PID\tMemory\tBlock\tCapacity\tStatus\tWaste"
for ((i=1; i<=totalProcesses; i++))
do
    blockFound=0
    for ((j=1; j<=totalBlocks; j++))
    do
        if (( allocated[j] == 0 && processSize[i] <= blockSize[j] ))
        then
            blockFound=$j
            break
        fi
    done
    if (( blockFound > 0 ))
    then
        allocated[blockFound]=1
        frag=$((blockSize[blockFound] - processSize[i]))
        totalFrag=$((totalFrag + frag))
        echo -e "$i\t${processSize[i]}\t\t$blockFound\t${blockSize[blockFound]}\tSuccess\t$frag"
    else
        echo -e "$i\t${processSize[i]}\t-\t-\tFailed\t-"
    fi
done
echo
echo "Total Memory Waste: $totalFrag"