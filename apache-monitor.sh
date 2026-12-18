#!/bin/bash
if systemctl is-active --quiet apache2; then
    echo "Apache is running normally."
else
    echo "Apache is DOWN. Restarting..."
    sudo systemctl restart apache2
    if systemctl is-active --quiet apache2; then
        echo "SUCCESS: Apache service restarted successfully."
    else
        echo "ERROR: Apache failed to restart."
    fi
fi
