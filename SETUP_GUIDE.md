# Odoo 18 Development Environment Setup

This is your Odoo 18 development environment setup on macOS.

## Setup Information

- **Python Version**: 3.11.13 (perfect for Odoo 18)
- **Odoo Version**: 18.0
- **Database**: PostgreSQL (odoo18_dev)
- **Location**: `/Users/kingashabil/Desktop/my_odoo_projects/odoo18`

## Directory Structure

```
odoo18/
├── addons/           # Official Odoo addons
├── custom_addons/    # Your custom modules go here
├── venv/            # Python virtual environment
├── odoo.conf        # Odoo configuration file
├── start_odoo.sh    # Production startup script
├── start_odoo_dev.sh # Development startup script (with hot-reload)
└── SETUP_GUIDE.md   # This file
```

## How to Start Odoo

### Method 1: Using the startup scripts (Recommended)

**For Development (with hot-reloading):**
```bash
./start_odoo_dev.sh
```

**For Production-like setup:**
```bash
./start_odoo.sh
```

### Method 2: Manual startup

1. Activate virtual environment:
```bash
source venv/bin/activate
```

2. Start Odoo:
```bash
python3 odoo-bin -c odoo.conf
```

## First Time Setup

1. Start Odoo using one of the methods above
2. Open your browser and go to: `http://localhost:8069`
3. Create your first database and admin user
4. Default master password is: `admin` (you can change this in odoo.conf)

## Development Features

- **Hot Reloading**: The development script includes automatic reloading when you make changes
- **Custom Addons**: Place your custom modules in the `custom_addons/` directory
- **Database Management**: Database operations are available through the web interface
- **Logging**: Check `odoo.log` for application logs

## Configuration

The main configuration is in `odoo.conf`. Key settings:

- **Database**: odoo18_dev (PostgreSQL)
- **Port**: 8069
- **Admin Password**: admin
- **Addons Path**: includes both official addons and custom_addons

## Creating Custom Modules

To create a new custom module:

1. Navigate to the custom_addons directory:
```bash
cd custom_addons
```

2. Create your module using Odoo's scaffold command:
```bash
../venv/bin/python ../odoo-bin scaffold my_module .
```

3. Restart Odoo and update the apps list to see your new module

## Troubleshooting

- If PostgreSQL is not running: `brew services start postgresql@14`
- If you get permission errors, make sure the startup scripts are executable: `chmod +x *.sh`
- Check `odoo.log` for detailed error messages
- Make sure port 8069 is not in use by another application

## Useful Commands

- **Install a module**: `python3 odoo-bin -c odoo.conf -i module_name`
- **Update a module**: `python3 odoo-bin -c odoo.conf -u module_name`
- **Update all modules**: `python3 odoo-bin -c odoo.conf -u all`
- **Create database**: `python3 odoo-bin -c odoo.conf -d new_database_name`

Happy coding with Odoo 18! 🎉
