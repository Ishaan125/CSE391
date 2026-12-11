#!/bin/bash

# 5.1) No Arguments
if [ $# -eq 0 ]; then
    echo "Usage: ./analyzer.sh LOGFILE [NUM_TO_SHOW]"
    exit 1
fi

LOGFILE="$1"
# 5.2) Optional Argument: NUM_TO_SHOW (defaults to 3)
NUM_TO_SHOW="${2:-3}"

# 4.1) Header (Warmup)
TOTAL_ENTRIES=$(wc -l < "$LOGFILE")
START_TIME=$(head -n 1 "$LOGFILE" | grep -oE '^\[[^]]+\]')
END_TIME=$(tail -n 1 "$LOGFILE" | grep -oE '^\[[^]]+\]')

echo "Processing $TOTAL_ENTRIES entries..."
echo "Time Range: $START_TIME - $END_TIME"
echo

# 4.2) 200 OKs
# Matches the 3-digit status code 200 immediately following the closing quote of [REQUEST]
OK_COUNT=$(grep -cE '^\[[^]]+\] "[^"]*" 200 ' "$LOGFILE")
OK_PCT=$(( OK_COUNT * 100 / TOTAL_ENTRIES ))

echo "$OK_COUNT/$TOTAL_ENTRIES ($OK_PCT%) requests succeeded (200 OKs)"
echo

# 4.3) Bot Analysis, Part 1
# Extracts the 3rd quoted field ([USER AGENT]), then matches "+http...) " containing "bot"
CRAWLER_URLS=$(cut -d '"' -f 6 "$LOGFILE" | grep -oE '\+http[^)]*\)' | grep 'bot' | sed -E 's/^\+(.*)\)$/\1/')

CRAWLER_COUNT=$(echo "$CRAWLER_URLS" | grep -c .)
UNIQUE_CRAWLERS=$(echo "$CRAWLER_URLS" | sort -u | grep -c .)
CRAWLER_PCT=$(( CRAWLER_COUNT * 100 / TOTAL_ENTRIES ))

echo "$CRAWLER_COUNT/$TOTAL_ENTRIES ($CRAWLER_PCT%) requests were made by crawlers"
echo "$UNIQUE_CRAWLERS unique crawlers were detected"
echo

# 4.4) Bot Analysis, Part 2
echo "Top $NUM_TO_SHOW crawlers:"
echo "$CRAWLER_URLS" | sort | uniq -c | sort -rn | head -n "$NUM_TO_SHOW"
echo

# 4.5) Course Analysis
echo "Top $NUM_TO_SHOW most-crawled courses:"
cut -d '"' -f 2 "$LOGFILE" | grep -oE '^GET /courses/cse[0-9]{3}[a-zA-Z]?(/| )' | sed -E 's|^GET /courses/(cse[0-9]{3}[a-zA-Z]?).*|\1|' | sort | uniq -c | sort -rn | head -n "$NUM_TO_SHOW"