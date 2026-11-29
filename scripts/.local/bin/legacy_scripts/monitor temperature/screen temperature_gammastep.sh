#!/bin/bash
## easy and short script for a gammastep togle
# Variable for the color temparature.
COLOR=4500

#set variable temp as the output of ps cax if gamma steep is not running it should be null
TEMP=$(ps cax | grep gammastep)

# If the variable above is null the execute gammasteep if it is not null then we kill gamasteep

if [[ -z "$TEMP" ]]; then
	gammastep -O $COLOR &
else
	pkill gammastep
fi
