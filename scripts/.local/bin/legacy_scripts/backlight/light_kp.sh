#!/bin/bash

# Acción: up o down
ACCION=$1
# Los buses I2C que identificamos (sin la ruta /dev/)
BUSES=(1 3 4)

for BUS in "${BUSES[@]}"; do
    if [ "$ACCION" == "up" ]; then
        # Suma 10 al valor actual
        ddcutil setvcp 10 + 10 --bus $BUS --noverify
    elif [ "$ACCION" == "down" ]; then
        # Resta 10 al valor actual
        ddcutil setvcp 10 - 10 --bus $BUS --noverify
    else
        echo "Uso: $0 [up|down]"
        exit 1
    fi
done

