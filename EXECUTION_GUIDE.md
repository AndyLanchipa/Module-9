# Assignment Execution Guide

This document provides step-by-step instructions for completing the database assignment.

## Pre-Execution Checklist

1. Ensure Docker Desktop is running
2. Navigate to the project directory
3. Verify all files are present

## Execution Steps

### 1. Start the Environment

```bash
# Option 1: Use the setup script
./setup.sh

# Option 2: Manual startup
docker-compose up --build
```

### 2. Access pgAdmin

1. Open browser and go to http://localhost:5050
2. Login with:
   - Email: admin@example.com
   - Password: admin

### 3. Connect to Database

1. In pgAdmin, right-click "Servers" and select "Create > Server"
2. In the "General" tab:
   - Name: FastAPI DB
3. In the "Connection" tab:
   - Host name/address: db
   - Port: 5432
   - Maintenance database: fastapi_db
   - Username: postgres
   - Password: password
4. Click "Save"

### 4. Execute SQL Commands

For each SQL file, follow these steps:

1. Navigate to: Servers > FastAPI DB > Databases > fastapi_db
2. Right-click on fastapi_db and select "Query Tool"
3. Copy and paste the SQL from each file in this order:

#### 4.1 Create Tables (create_tables.sql)
```sql
-- Copy and paste content from sql/create_tables.sql
-- Take screenshot showing successful table creation
```

#### 4.2 Insert Data (insert_data.sql)
```sql
-- Copy and paste content from sql/insert_data.sql
-- Take screenshot showing successful data insertion
```

#### 4.3 Query Data (queries.sql)
```sql
-- Execute each query separately
-- Take screenshots of each query result
```

#### 4.4 Update Data (update_data.sql)
```sql
-- Copy and paste content from sql/update_data.sql
-- Take screenshot showing successful update
```

#### 4.5 Delete Data (delete_data.sql)
```sql
-- Copy and paste content from sql/delete_data.sql
-- Take screenshot showing successful deletion
```

### 5. Verify Results

After each operation, you can verify the changes by running:
```sql
SELECT * FROM users;
SELECT * FROM calculations;
```

## Screenshot Requirements

For each SQL operation, capture:
1. The SQL command in the query window
2. The execution result/success message
3. The data output (for SELECT queries)

## Stopping the Environment

When finished:
```bash
docker-compose down
```

## Common Issues and Solutions

### Issue: Cannot connect to pgAdmin
- Solution: Wait a few minutes for containers to fully start

### Issue: Database connection failed
- Solution: Ensure you use "db" as hostname, not "localhost"

### Issue: Containers won't start
- Solution: Check if ports 5432, 5050, 8000 are available

### Issue: Permission denied on setup.sh
- Solution: Run `chmod +x setup.sh` first
