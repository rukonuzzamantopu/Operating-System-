#!/bin/bash

limit=25

memory=()
files=()
waste=()
used=()
worstBlock=()

waste2=()
used2=()
firstBlock=()

for ((i=0; i<limit; i++))
do
    memory[i]=0
    files[i]=0
    waste[i]=0
    used[i]=0
    worstBlock[i]=0

    waste2[i]=0
    used2[i]=0
    firstBlock[i]=0
done

read -p "Number of memory blocks: " totalBlocks
read -p "Number of files: " totalFiles

echo
echo "Enter memory block capacities:"

for ((i=1; i<=totalBlocks; i++))
do
    read -p "Capacity of block $i: " memory[i]
done

echo
echo "Enter file sizes:"

for ((i=1; i<=totalFiles; i++))
do
    read -p "Size of file $i: " files[i]
done

# Worst Fit Allocation

for ((i=1; i<=totalFiles; i++))
do
    maxWaste=0

    for ((j=1; j<=totalBlocks; j++))
    do
        if (( used[j] == 0 ))
        then
            remaining=$((memory[j] - files[i]))

            if (( remaining >= 0 ))
            then
                if (( worstBlock[i] == 0 || maxWaste < remaining ))
                then
                    worstBlock[i]=$j
                    maxWaste=$remaining
                fi
            fi
        fi
    done

    waste[i]=$maxWaste

    if (( worstBlock[i] != 0 ))
    then
        used[worstBlock[i]]=1
    fi
done

echo
echo "===== WORST FIT ALLOCATION ====="

echo -e "File\tSize\tBlock\tCapacity\tWaste"

for ((i=1; i<=totalFiles; i++))
do
    block=${worstBlock[i]}

    if (( block != 0 ))
    then
        echo -e "$i\t${files[i]}\t$block\t${memory[block]}\t\t${waste[i]}"
    else
        echo -e "$i\t${files[i]}\t-\t-\t\t-"
    fi
done

# First Fit Allocation

for ((i=1; i<=totalFiles; i++))
do
    for ((j=1; j<=totalBlocks; j++))
    do
        if (( used2[j] != 1 ))
        then
            remaining=$((memory[j] - files[i]))

            if (( remaining >= 0 ))
            then
                firstBlock[i]=$j
                waste2[i]=$remaining
                used2[j]=1
                break
            fi
        fi
    done
done

echo
echo "===== FIRST FIT ALLOCATION ====="

echo -e "File\tSize\tBlock\tCapacity\tWaste"

for ((i=1; i<=totalFiles; i++))
do
    block=${firstBlock[i]}

    if (( block != 0 ))
    then
        echo -e "$i\t${files[i]}\t$block\t${memory[block]}\t\t${waste2[i]}"
    else
        echo -e "$i\t${files[i]}\t-\t-\t\t-"
    fi
done