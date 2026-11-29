#!/bin/bash

# Acción: up o down
ACCION=$1
# Los buses I2C que identificamos (sin la ruta /dev/)
MON=3
MTW=1

CMON=$(ddcutil --terse getvcp 10 --bus $MON | awk '{print $4}')
#CMTW=$(ddcutil --terse getvcp 10 --bus $MTW | awk '{print $4}')

if [ "$ACCION" == "up" ]; then
    ddcutil setvcp 10 + 20 --bus $MON --noverify
elif [ "$CMON" == "0" ]; then
    :
elif [ "$ACCION" == "down" ]; then
    ddcutil setvcp 10 - 20 --bus $MON --noverify
fi

MVAL=$(ddcutil --terse getvcp 10 --bus $MON | awk '{print $4}')
CMTW=$(($MVAL-30))
if (("$CMTW" < 0)); then
    ddcutil setvcp 10 0 --bus $MTW --noverify
else
    ddcutil setvcp 10 $CMTW --bus $MTW --noverify
fi 

