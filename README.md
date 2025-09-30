
# How to Run the Project

Follow the steps below to set up and run the project. These scripts are located in the `container/apps/scripts/` directory.

## Steps to Get Started

1. **Configure environment variables**

Navigate to the `container/apps/env/` directory and update the environment files with the required variables. Ensure all necessary values are provided for your local setup or deployment target.

2. **Navigate to the scripts directory**

```bash
   cd container/apps/scripts/
```

3. **Generate required keys**

```bash
   ./create-keys.sh
```

   *This script generates cryptographic keys required for secure communication or authentication within the application. Make sure this step completes successfully before continuing.*

4. **Start the application**

```bash
   ./start.sh
```

   *This script launches the application and its required services, such as Docker containers or background processes.*


4. **Import the database**

```bash
   ./import-db.sh
```

   *This script restores or initializes the database with required data—useful for local development or staging environments.
     ⚠️ Important: Only run this script the first time the project is being deployed*

---

## 📝 Script Descriptions

| Script           | Description                                                              |
| ---------------- | ------------------------------------------------------------------------ |
| `create-keys.sh` | Generates SSL keys or other cryptographic assets needed for the project. |
| `start.sh`       | Starts the application, including containers, services, or daemons.      |
| `import-db.sh`   | Imports or restores the database schema and seed data into the system.   |

---

 **Tip:** Make sure you have the required permissions to execute the scripts. You may need to run:

```bash
chmod +x *.sh
```

