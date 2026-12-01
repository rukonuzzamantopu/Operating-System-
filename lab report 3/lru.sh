#!/bin/bash

pageList=()
frameList=()
recentTime=()

read -p "Total pages: " totalPages

echo "Enter page reference sequence:"

for ((i=0; i<totalPages; i++))
do
    read -p "Page $((i+1)): " pageList[i]
done

read -p "Total frames: " totalFrames

faults=0
clock=0

# Initialize frames

for ((i=0; i<totalFrames; i++))
do
    frameList[i]=-1
    recentTime[i]=-1
done

echo
echo "===== LRU PAGE REPLACEMENT ====="

for ((i=0; i<totalPages; i++))
do
    pageFound=0
    replacePosition=0

    # Search for the requested page

    for ((j=0; j<totalFrames; j++))
    do
        if (( frameList[j] == pageList[i] ))
        then
            pageFound=1
            recentTime[j]=$clock
            break
        fi
    done

    # Replace the least recently used page

    if (( pageFound == 0 ))
    then
        oldestTime=${recentTime[0]}

        for ((j=0; j<totalFrames; j++))
        do
            if (( frameList[j] == -1 ))
            then
                replacePosition=$j
                break
            fi

            if (( recentTime[j] < oldestTime ))
            then
                oldestTime=${recentTime[j]}
                replacePosition=$j
            fi
        done

        frameList[replacePosition]=${pageList[i]}
        recentTime[replacePosition]=$clock

        faults=$((faults + 1))
    fi

    clock=$((clock + 1))

    echo -n "Page ${pageList[i]}: "

    for ((j=0; j<totalFrames; j++))
    do
        if (( frameList[j] == -1 ))
        then
            echo -n "- "
        else
            echo -n "${frameList[j]} "
        fi
    done

    if (( pageFound == 0 ))
    then
        echo "-> Page Fault"
    else
        echo "-> Page Hit"
    fi
done

echo
echo "Total Page Faults: $faults"