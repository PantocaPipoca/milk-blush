#!/usr/bin/env python3
# Shows the current block of the daily schedule in Waybar.
# Reads schedule.json, or schedule.example.json if you have not made your own yet.

import json
from datetime import datetime
from pathlib import Path

WAYBAR_DIR = Path.home() / ".config/waybar"


def to_minutes(hhmm):
    hours, minutes = hhmm.split(":")
    return int(hours) * 60 + int(minutes)


def main():
    schedule_file = WAYBAR_DIR / "schedule.json"
    if not schedule_file.exists():
        schedule_file = WAYBAR_DIR / "schedule.example.json"

    schedule = json.loads(schedule_file.read_text())

    now = datetime.now()
    current = now.hour * 60 + now.minute

    output = {"text": "", "tooltip": "No block right now"}

    for block in schedule:
        start = to_minutes(block["start"])
        end = to_minutes(block["end"])

        # A block that ends at 00:00 runs until midnight
        if end == 0:
            end = 24 * 60

        if start <= current < end:
            output = {
                "text": f"({block['label']})",
                "tooltip": f"{block['start']} - {block['end']}",
            }
            break

    print(json.dumps(output))


main()
