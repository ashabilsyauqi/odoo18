#!/bin/bash

# Activate virtual environment
source venv/bin/activate

# Start Odoo with configuration file and development options
python3 odoo-bin -c odoo.conf --dev=reload,qweb,werkzeug,xml
