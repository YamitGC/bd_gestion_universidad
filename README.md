# Academic Management Database — gestion_academica_universidad

A PostgreSQL project that models students, professors, courses, and enrollments for a university, built as part of a database fundamentals exercise. It covers schema design, data manipulation, subqueries, views, access control, and transactions.

## Tech Stack

- **Database engine:** PostgreSQL 17
- **Container:** Docker / Docker Compose
- **Client:** pgAdmin (or any PostgreSQL client of your choice)

## Getting Started

### 1. Run the database with Docker

The project includes a `docker-compose.yml` that spins up a PostgreSQL 17 container and automatically creates the database.

```yaml
services:
  db:
    image: postgres:17
    container_name: db_universidad

    environment:
      POSTGRES_DB: gestion_academica_universidad
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: admin

    ports:
      - "5433:5432"

    volumes:
      - gestion_academica_universidad-data:/var/lib/postgresql/data

volumes:
  gestion_academica_universidad-data:
```

Start the container:

```bash
docker compose up -d
```

> **Note:** Since `POSTGRES_DB` already creates the database automatically on first startup, the SQL scripts below should **not** include a `CREATE DATABASE` statement — start directly from table creation.

### 2. Connect from pgAdmin

| Setting  | Value                          |
|----------|---------------------------------|
| Host     | `localhost`                     |
| Port     | `5433`                          |
| Username | `postgres`                      |
| Password | `admin`                         |
| Database | `gestion_academica_universidad` |

### 3. Connect from DBeaver (step by step)

If you prefer DBeaver over pgAdmin, follow these steps once the Docker container is running:

1. **Start the container first.** From the project folder (where `docker-compose.yml` lives), run:
   ```bash
   docker compose up -d
   ```
   Confirm it's running with:
   ```bash
   docker ps
   ```
   You should see `db_universidad` listed with port `5433->5432`.

2. **Open DBeaver** and click **Database → New Database Connection** (or the "plug with a `+`" icon in the toolbar).

3. **Select PostgreSQL** from the list of database types and click **Next**.

4. **Fill in the connection settings** on the "Main" tab:

   | Field     | Value                          |
   |-----------|----------------------------------|
   | Host      | `localhost`                      |
   | Port      | `5433`                           |
   | Database  | `gestion_academica_universidad`  |
   | Username  | `postgres`                       |
   | Password  | `admin`                          |

   Check **"Save password"** so you don't have to re-enter it every time.

5. **Click "Test Connection"** at the bottom left.
   - If DBeaver prompts you to download the PostgreSQL JDBC driver (this happens on first use), click **Download**.
   - You should see a "Connected" success message. If it fails, double-check the container is running (`docker ps`) and that port `5433` isn't blocked or in use by another process.

6. **Click "Finish"** to save the connection. It will appear in the Database Navigator panel on the left, under the name you gave it (or `localhost` by default).

7. **Open a SQL editor** against this connection: right-click the connection → **SQL Editor → Open SQL Script**, or use the shortcut (usually `SQL Editor` button in the toolbar).

8. **Run your scripts in order.** Open each `.sql` file (or paste its content) and execute it in this sequence:
   1. `01_task1_diseno_bd.sql` — creates the tables (skip any `CREATE DATABASE` line, since Docker already created it via `POSTGRES_DB`)
   2. `02_task2_insercion_datos.sql` — inserts the sample data
   3. `03_task3_consultas_manipulacion.sql` — run each query individually to inspect results
   4. `04_task4_subconsultas_funciones.sql`
   5. `05_task5_vista.sql`
   6. `06_task6_permisos_transacciones.sql`

   In DBeaver you can execute a single statement with `Ctrl+Enter` (place your cursor inside the statement) or the whole script with `Alt+X` (Execute SQL Script). Running statements one at a time is recommended for Tasks 3, 4, and 6, so you can review each result before moving to the next.

9. **Browse your data visually:** expand the connection in the Database Navigator → `Databases` → `gestion_academica_universidad` → `Schemas` → `public` → `Tables`, and double-click any table to view its rows in a spreadsheet-like grid.

10. **Stop the container when you're done** (your data persists thanks to the Docker volume):
    ```bash
    docker compose down
    ```
    To remove the data completely and start fresh, add `-v`: `docker compose down -v`.

## Project Tasks

### Task 1 — Initial Design and Database Creation

Defines the four core tables with their primary keys, foreign keys, and constraints:

- **estudiantes**: `id_estudiante` (PK, auto-increment), `nombre_completo`, `correo_electronico` (UNIQUE), `genero`, `identificacion` (UNIQUE), `carrera`, `fecha_nacimiento`, `fecha_ingreso`
- **docentes**: `id_docente` (PK, auto-increment), `nombre_completo`, `correo_institucional` (UNIQUE), `departamento_academico`, `anios_experiencia`
- **cursos**: `id_curso` (PK, auto-increment), `nombre`, `codigo` (UNIQUE), `creditos`, `semestre`, `id_docente` (FK → docentes, `ON DELETE SET NULL`)
- **inscripciones**: `id_inscripcion` (PK, auto-increment), `id_estudiante` (FK → estudiantes, `ON DELETE CASCADE`), `id_curso` (FK → cursos, `ON DELETE CASCADE`), `fecha_inscripcion`, `calificacion_final`

`NOT NULL`, `UNIQUE`, and `CHECK` constraints are applied where appropriate (e.g., non-negative experience, valid grade range, valid semester range).

### Task 2 — Data Insertion

Populates the schema with test data:

- 3 professors
- 5 students
- 4 courses (each linked to a professor)
- 8 enrollments distributed across students and courses

Insertion order matters due to foreign key dependencies: `docentes` → `estudiantes` → `cursos` → `inscripciones`.

### Task 3 — Basic Queries and Manipulation

- List all students with their enrollments and courses (`JOIN`)
- List courses taught by professors with more than 5 years of experience
- Average grade per course (`GROUP BY` + `AVG`)
- Students enrolled in more than one course (`HAVING COUNT(*) > 1`)
- `ALTER TABLE`: add an `estado_academico` column to `estudiantes`
- Delete a professor and observe the effect on their courses (demonstrates `ON DELETE SET NULL` behavior on the foreign key)
- Courses with more than 2 enrolled students (`GROUP BY` + `COUNT` + `HAVING`)

### Task 4 — Subqueries and Functions

- Students whose average grade is above the overall average (`AVG()` + subquery)
- Majors with students enrolled in courses of semester ≥ 2 (`IN` or `EXISTS`)
- General indicators using `ROUND`, `SUM`, `MAX`, `MIN`, and `COUNT`

### Task 5 — View Creation

Creates `vista_historial_academico`, combining student name, course name, professor name, semester, and final grade into a single queryable view (`estudiantes` + `inscripciones` + `cursos` + `docentes`).

### Task 6 — Access Control and Transactions

- Creates a `revisor_academico` role with **read-only** access to the view (`GRANT SELECT`)
- Explicitly revokes write permissions on `inscripciones` for that role (`REVOKE`)
- Simulates a grade update using `BEGIN`, `SAVEPOINT`, `ROLLBACK TO`, and `COMMIT` to demonstrate partial rollback within a transaction

## Acceptance Criteria

- [x] Database created with all tables, PK/FK relationships, and constraints (`NOT NULL`, `UNIQUE`, `CHECK`)
- [x] Minimum data inserted (5 students, 3 professors, 4 courses, 8 enrollments)
- [x] Task 3 queries demonstrate `JOIN`, `GROUP BY`, `AVG`, `HAVING`, `ALTER TABLE`, and `ON DELETE` behavior
- [x] Task 4 subqueries and functions return correct results (above-average filter, `IN`/`EXISTS`, `ROUND`/`SUM`/`MAX`/`MIN`/`COUNT`)
- [x] `vista_historial_academico` view created with the required columns
- [x] Permissions and transactions configured and demonstrated (`GRANT`/`REVOKE`; `BEGIN`/`SAVEPOINT`/`ROLLBACK`/`COMMIT`)