#!/bin/bash
# MON represnts the main monitor and it is the source of truth,
# by that logic doesnt matter what the second monitor is doing
# MTW and other monitor should obey what MON is doing.
MON=3
MTW=1

# Read only the state of the first monitor
TMON=$(ddcutil --terse getvcp 14 --bus $MON | awk '{print $4}')

# execute in other monitors
if [ "$TMON" == "x02" ]; then 
    ddcutil setvcp 14 0x0e --bus $MON --noverify &
    ddcutil setvcp 14 0x0e --bus $MTW --noverify
else
    ddcutil setvcp 14 0x02 --bus $MON --noverify &
    ddcutil setvcp 14 0x02 --bus $MTW --noverify
fi

wait
