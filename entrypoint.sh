#!/bin/bash
cd /home/container || exit 1

echo "DEBUG: STARTUP=${STARTUP}"
echo "DEBUG: PATH=${PATH}"

MODIFIED_STARTUP=$(eval echo $(echo ${STARTUP} | sed -e 's/{{/${/g' -e 's/}}/}/g'))
echo "DEBUG: MODIFIED_STARTUP=${MODIFIED_STARTUP}"

exec ${MODIFIED_STARTUP}
