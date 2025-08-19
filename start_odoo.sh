#!/bin/bash

# Activate virtual environment
source venv/bin/activate

# Start Odoo with configuration file
python3 odoo-bin -c odoo.conf

# Optional: Add --dev=reload,qweb,werkzeug,xml for hot reloading during development
# python3 odoo-bin -c odoo.conf --dev=reload,qweb,werkzeug,xml
