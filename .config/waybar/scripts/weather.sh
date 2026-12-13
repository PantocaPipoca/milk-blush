#!/usr/bin/env bash
# Weather for Waybar with monochrome Material Design icons (no coloured emoji).
# The city comes from ~/.config/waybar/weather-location (see weather-location.example).
# Without that file, wttr.in guesses the location from your IP.

set -u

location=""
location_file="$HOME/.config/waybar/weather-location"
if [[ -r "$location_file" ]]; then
    location="$(head -n 1 "$location_file" | tr ' ' '+')"
fi

data="$(curl --silent --max-time 5 "https://wttr.in/${location}?m&format=%C|%t|%h|%w")"

if [[ -z "$data" ]]; then
    printf '{"text":"󰖐 --","tooltip":"Weather unavailable","class":"error"}\n'
    exit 0
fi

IFS='|' read -r condition temperature humidity wind <<< "$data"

temperature="${temperature#+}"
lower="${condition,,}"
hour="$(date +%H)"
hour=$((10#$hour))

night=0
if [[ $hour -ge 20 || $hour -lt 7 ]]; then
    night=1
fi

icon='󰖐'                                   # cloudy, default
if [[ "$lower" == *thunder* ]]; then
    icon='󰖓'                               # lightning
elif [[ "$lower" == *snow* || "$lower" == *sleet* || "$lower" == *ice* ]]; then
    icon='󰖘'                               # snowy
elif [[ "$lower" == *rain* || "$lower" == *drizzle* || "$lower" == *shower* ]]; then
    icon='󰖗'                               # rainy
elif [[ "$lower" == *fog* || "$lower" == *mist* || "$lower" == *haze* ]]; then
    icon='󰖑'                               # fog
elif [[ "$lower" == *partly* ]]; then
    if [[ $night -eq 1 ]]; then
        icon='󰼱'                           # night partly cloudy
    else
        icon='󰖕'                           # partly cloudy
    fi
elif [[ "$lower" == *sunny* || "$lower" == *clear* ]]; then
    if [[ $night -eq 1 ]]; then
        icon='󰖔'                           # night
    else
        icon='󰖙'                           # sunny
    fi
fi

condition="${condition//\"/\\\"}"
wind="${wind//\"/\\\"}"

printf '{"text":"%s  %s","tooltip":"%s\\nHumidity: %s\\nWind: %s","class":"weather"}\n' \
    "$icon" "$temperature" "$condition" "$humidity" "$wind"