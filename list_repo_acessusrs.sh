#!/bin/bash

###########

#About: Script lists users who have access [minimum read] to the repo
#Author: Vishal
#date: 12-11-2025

###########

#exit on error and pipefail
set -e
set -o pipefail

#helper functio for no arguements
helper() {
  local no_of_cmd_args=2
  if [ $# -ne $no_of_cmd_args ]; then
     echo "Error: Scripts needs owner/org name and repo name as cmd arguements"
     exit 1
  fi
}
helper "$@"

#set the api url
API_URL="https://api.github.com"

#set github username and personal access token
USERNAME=$username
TOKEN=$token

#get user/org and repository information
REPO_OWNER=$1
REPO_NAME=$2

#function to set the endpoint and run api
function github_api_get_list {
  local endpoint=$1
  local url="${API_URL}/${endpoint}"

  
  #send get request
  curl -s \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $TOKEN" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  $url
}

#function to lsit the users with acces on the repo
function list_users_with_access {
  
  local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"

  #Fetc the list of collaborators on the respository 
  collaborators="$(github_api_get_list "$endpoint" | jq -r '.[] | select(.permissions.pull == true) | .login')"

  #Display the list of collaborators with access
  if [[ -z "$collaborators" ]]; then
        echo "No users with read access found for ${REPO_OWNER}/${REPO_NAME}."
  else
        echo "Users with read access to ${REPO_OWNER}/${REPO_NAME}:"
        echo "$collaborators"
  fi

}



#Main Script
echo "Listing users with access to $REPO_OWNER/$REPO_NAME ..."
list_users_with_access
