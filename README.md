# FastAPI Calculator with PostgreSQL and pgAdmin

This project demonstrates a FastAPI application integrated with PostgreSQL database and pgAdmin for database management.

## Setup Instructions

### Prerequisites
- Docker and Docker Compose installed on your system

### Running the Application

1. Clone this repository
2. Navigate to the project directory
3. Run the following command:
   ```bash
   docker-compose up --build
   ```

### Accessing Services

- **FastAPI Application**: http://localhost:8000
- **pgAdmin**: http://localhost:5050
  - Email: admin@example.com
  - Password: admin

### pgAdmin Database Connection

When connecting to the database in pgAdmin:
- Host: db
- Port: 5432
- Database: fastapi_db
- Username: postgres
- Password: password

### SQL Operations

The `sql/` directory contains all the SQL scripts needed for this assignment:

1. `create_tables.sql` - Creates users and calculations tables
2. `insert_data.sql` - Inserts sample data
3. `queries.sql` - Sample queries including joins
4. `update_data.sql` - Updates a record
5. `delete_data.sql` - Deletes a record

### Running SQL Commands

1. Access pgAdmin at http://localhost:5050
2. Connect to the PostgreSQL server using the credentials above
3. Select the `fastapi_db` database
4. Use the Query Tool to run the SQL commands from the sql/ directory

## Assignment Steps

### Step 1: Set Up Environment
- Ensure Docker and Docker Compose are installed
- Run `docker-compose up --build`
- Verify access to pgAdmin at http://localhost:5050

### Step 2: Connect to Database in pgAdmin
- Login to pgAdmin with provided credentials
- Add a new server connection with the database details above
- Navigate to the `fastapi_db` database

### Step 3: Execute SQL Operations
Execute the SQL files in this order:

1. **Create Tables** (`sql/create_tables.sql`)
   - Creates the users table with id, username, email, and created_at
   - Creates the calculations table with foreign key relationship to users

2. **Insert Data** (`sql/insert_data.sql`)
   - Adds two users: alice and bob
   - Adds three calculations linked to these users

3. **Query Data** (`sql/queries.sql`)
   - Retrieves all users
   - Retrieves all calculations
   - Performs a JOIN to show username with calculation details

4. **Update Record** (`sql/update_data.sql`)
   - Updates the result of calculation with id = 1

5. **Delete Record** (`sql/delete_data.sql`)
   - Deletes the calculation with id = 2

### Step 4: Document Results
Take screenshots of each SQL execution showing:
- The SQL command
- The successful execution message
- The query results (where applicable)

## Project Structure

```
├── docker-compose.yml          # Docker Compose configuration
├── Dockerfile                  # FastAPI container setup
├── requirements.txt           # Python dependencies
├── main.py                    # FastAPI application
├── sql/                       # SQL scripts directory
│   ├── create_tables.sql     # Table creation
│   ├── insert_data.sql       # Data insertion
│   ├── queries.sql           # Query examples
│   ├── update_data.sql       # Update operations
│   └── delete_data.sql       # Delete operations
└── README.md                 # This file
```

## Database Schema

### Users Table
- `id` (SERIAL PRIMARY KEY)
- `username` (VARCHAR(50) UNIQUE)
- `email` (VARCHAR(100) UNIQUE)
- `created_at` (TIMESTAMP)

### Calculations Table
- `id` (SERIAL PRIMARY KEY)
- `operation` (VARCHAR(20))
- `operand_a` (FLOAT)
- `operand_b` (FLOAT)
- `result` (FLOAT)
- `timestamp` (TIMESTAMP)
- `user_id` (INTEGER, FOREIGN KEY)

## Troubleshooting

### Services Not Starting
- Ensure Docker is running
- Check if ports 5432, 5050, and 8000 are available
- Run `docker-compose down` and then `docker-compose up --build`

### Cannot Connect to Database in pgAdmin
- Verify the database service is running: `docker-compose ps`
- Use hostname `db` (not localhost) when connecting from pgAdmin
- Check credentials match those in docker-compose.yml

### Permission Issues
- On macOS/Linux, ensure your user has Docker permissions
- Try running with `sudo` if necessary
