#!/bin/bash

LOG="scanner.log"
PORTS="21,22,80,443,3389,8080"

while true; do
  clear
  echo "--- Port Scanner ---"
  echo "1. Simple Scan"
  echo "2. Fast Scan"
  echo "3. Service Scan"
  echo "4. Ping Test"
  echo "5. View Log"
  echo "6. Exit"
  read -p "Selection: " CHOICE

  [ "$CHOICE" == "6" ] && exit 0
  
  if [ "$CHOICE" -ge 1 ] && [ "$CHOICE" -le 4 ]; then
    read -p "Target IP: " TARGET
  fi

  case "$CHOICE" in
    1)
      echo "Scanning $TARGET..."
      nmap -p "$PORTS" "$TARGET" | tee -a "$LOG"
      ;;
    2)
      echo "Fast scanning $TARGET..."
      nmap -F "$TARGET" | tee -a "$LOG"
      ;;
    3)
      echo "Detecting services on $TARGET..."
      nmap -sV -p "$PORTS" "$TARGET" | tee -a "$LOG"
      ;;
    4)
      ping -c 4 "$TARGET" | tee -a "$LOG"
      ;;
    5)
      if [ -f "$LOG" ]; then
        cat "$LOG"
      else
        echo "No log found."
      fi
      read -p "Press Enter to continue"
      ;;
    *)
      echo "Invalid option"; sleep 1
      ;;
  esac
  sleep 2
done
