#!/bin/bash
# backup.sh - Robust backup with proper error handling

set -euo pipefail

#configuration
 SOURCE_DIR="${1:-.}"
 BACKUP_DIR="$HOME/backups"
 TIMESTAMP=$(date +%Y%m%d_%H%M%S)
 BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"


#error codes
 readonly E_SUCCESS=0
 readonly E_NO_SOURCE=1
 readonly E_BACKUP_FAILED=2
 readonly E_VERIFY_FAILED=3

#error handling 
 error(){
   echo "Error: $1" >&2
   exit "${2:-1}"
}
 

#cleanup temp files on exit
 cleanup(){
   if [ -f "$BACKUP_FILE.tmp" ]; then
      rm -f "$BACKUP_FILE.tmp"
   fi
 }

 trap cleanup EXIT

#validate source
 validate_source(){
   if [ ! -d "$SOURCE_DIR" ]; then
      error "Source directory not found: $SOURCE_DIR" $E_NO_SOURCE
   fi
 
   echo "Source: $SOURCE_DIR"
   echo "Backup: $BACKUP_FILE"
 }


#creates backup directory
 make_dire(){
   mkdir -p "$BACKUP_DIR" || error "Cannot create backup directory" $E_BACKUP_FAILED
 }

#create backup
 create_backup(){
   echo "Creating backup..."
   if ! sudo tar -czf "$BACKUP_FILE.tmp" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>/dev/null; then
       error "Backup creation failed" $E_BACKUP_FAILED
   fi
    mv "$BACKUP_FILE.tmp" "$BACKUP_FILE"
 }


#verify backup
 
 validate_source
 make_dire
 create_backup


 echo "Verifying backup..."
 if ! sudo tar -tzf "$BACKUP_FILE" > /dev/null 2>&1; then
 error "Backup verification failed" $E_VERIFY_FAILED
 fi

#final report
 
 size=$(du -h "$BACKUP_FILE" | cut -f1 )
 files=$(tar -tzf "$BACKUP_FILE" | wc -l )
 echo ""

 echo "=== Backup Complete ==="
 echo "File: $BACKUP_FILE"
 echo "Size: $size"
 echo "Files: $files"
 exit $E_SUCCESS





