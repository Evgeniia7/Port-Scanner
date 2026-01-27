#!/bin/bash

LOG="scanner.log"
DEFAULT_PORTS="21,22,80,443,3389,8080"

check_nmap() {
  if ! command -v nmap &>/dev/null; then
    echo "nmap is not installed."
    read -p "Install nmap now? (y/n): " ANSWER
    if [[ "$ANSWER" =~ ^[Yy]$ ]]; then
      sudo apt update && sudo apt install -y nmap
    else
      echo "nmap is required to continue."
      exit 1
    fi
  fi
}

get_ports() {
  read -p "Enter ports (comma-separated) or press Enter for default [$DEFAULT_PORTS]: " PORTS
  [ -z "$PORTS" ] && PORTS="$DEFAULT_PORTS"
}

while true; do
  clear
  echo "--- Port Scanner (Bash) ---"
  echo "1. Simple Scan"
  echo "2. Fast Scan"
  echo "3. Service Scan"
  echo "4. Ping Test"
  echo "5. View Log"
  echo "6. Exit"
  read -p "Selection: " CHOICE

  [ "$CHOICE" = "6" ] && exit 0

  if [[ "$CHOICE" =~ ^[1-4]$ ]]; then
    read -p "Target IP / Hostname: " TARGET
  fi

  case "$CHOICE" in
    1)
      check_nmap
      get_ports
      nmap -p "$PORTS" "$TARGET" | tee -a "$LOG"
      ;;
    2)
      check_nmap
      nmap -F "$TARGET" | tee -a "$LOG"
      ;;
    3)
      check_nmap
      get_ports
      nmap -sV -p "$PORTS" "$TARGET" | tee -a "$LOG"
      ;;
    4)
      ping -c 4 "$TARGET" | tee -a "$LOG"
      ;;
    5)
      [ -f "$LOG" ] && cat "$LOG" || echo "No log found."
      read -p "Press Enter to continue"
      ;;
    *)
      echo "Invalid option"
      sleep 1
      ;;
  esac
done
