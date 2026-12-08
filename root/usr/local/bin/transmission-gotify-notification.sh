#!/usr/bin/env sh

# Gotify server base url
GOTIFY_URL="GOTIFYURL"

# Gotify application token
GOTIFY_TOKEN="GOTIFYTOKEN"

# Notification message
TITLE="Transmission: Download Completed"
MESSAGE="${TR_TORRENT_NAME}"

# Prepares the request url
GOTIFY_MESSAGE_URL="${GOTIFY_URL%/}/message"

# Prepares the the directory for saving the logs
BASEDIR=/config

# Sends the notification to the gotify server and save the response content into gotify-notification.log
curl -S -X POST \
  -H "Authorization: Bearer ${GOTIFY_TOKEN}" \
  -d "title=${TITLE}" \
  -d "message=${MESSAGE}" \
  -d "priority=0" \
  "${GOTIFY_MESSAGE_URL}" -w "\n" | tee -a "${BASEDIR}/gotify-notification.log"

# Prints a info message in the console
echo "[${TR_TIME_LOCALTIME}]-[${TR_TORRENT_NAME}] Download completed. Gotify notification sent."
