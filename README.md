# 📚 Book Management System

<p align="center">
  <img src="docs/images/three-tier-architecture.png" alt="Three-tier Book Management application architecture and API debugging tools" width="100%">
</p>

A full-stack book management application built with **React, Python Flask, REST APIs and SQLite**. It supports book CRUD operations with automated backend, API integration and browser end-to-end testing.

## 1. Technology Stack

| Layer | Technology |
|:---|:---|
| Frontend | React, Vite |
| Backend | Python, Flask, REST API |
| Database | SQLite |
| Testing | Pytest, Postman/Newman, Playwright |
| Debugging | Browser DevTools, tcpdump, Thunder Client, Wireshark, DBeaver |

## 2. Prerequisites

| Software | Requirement |
|:---|:---|
| Python | 3.8+ |
| Node.js | 16+ and npm |
| Git | For cloning the repository |
| Chromium | Installed through Playwright |

**Database:** SQLite is used through Python's built-in `sqlite3` module. No separate database server is required.

## 3. Initial Setup

Run commands from the repository root unless stated otherwise.

### Step 1 – Clone the repository

```bash
git clone https://github.com/neetigupta201-dev/book-management-system.git
```

```bash
cd book-management-system
```

### Step 2 – Create and activate the Python virtual environment

```bash
python3 -m venv Server/.venv
```

```bash
source Server/.venv/bin/activate
```

### Step 3 – Install Python dependencies

Do not install with the system `pip`. Create and activate `Server/.venv`, then use:

```bash
python -m pip install --upgrade pip
```

```bash
python -m pip install -r Server/requirements.txt
```

### Step 4 – Install frontend dependencies

```bash
cd Client
```

```bash
npm ci
```

```bash
npx playwright install chromium
```

```bash
cd ..
```

### Step 5 – Install Newman dependencies

```bash
cd Server/tests/postman_newman
```

```bash
npm ci
```

```bash
cd ../../..
```

## 4. How to Run the Application

Start the backend and frontend in separate terminals.

### Terminal 1 – Flask backend

```bash
source Server/.venv/bin/activate
```

```bash
cd Server
```

```bash
python app.py
```

**Backend:** `http://127.0.0.1:5001`

The application initializes `Server/books.db` and its `book` table automatically.

### Terminal 2 – React frontend

```bash
cd Client
```

```bash
npm run dev
```

**Frontend:** `http://localhost:5173`

### REST API endpoints

| Method | Endpoint | Purpose |
|:---:|:---|:---|
| GET | `/` | List books |
| POST | `/create` | Create a book |
| PUT | `/update/<id>` | Update a book |
| DELETE | `/delete/<id>` | Delete a book |
| GET | `/health` | API/database health |

Verify the API:

```bash
curl http://127.0.0.1:5001/health
```

## 5. How to Execute Test Suites

The repository has three complementary test layers:

```text
┌─────────────────────────────────────────────┐
│             BOOK MANAGEMENT APP             │
└──────────────────────┬──────────────────────┘
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
      ┌────────┐  ┌────────┐  ┌────────────┐
      │ Pytest │  │ Newman │  │ Playwright │
      └───┬────┘  └───┬────┘  └─────┬──────┘
          │           │             │
          ▼           ▼             ▼
       Backend     REST API      Browser UI
       testing     testing       E2E testing
          └───────────┼─────────────┘
                      ▼
              ┌───────────────┐
              │ Unified Report│
              └───────────────┘
```

### 5.1 Pytest – backend testing

The Flask test client runs these tests without starting the Flask HTTP server. Coverage includes CRUD operations, input validation, negative cases, simulated database failures and HTTP `404`/`405` handling.

Activate the environment:

```bash
source Server/.venv/bin/activate
```

Run from the repository root:

```bash
python -m pytest Server/tests/pytest/ -v --json-report --json-report-file=Server/tests/pytest/pytest-report.json --tb=short
```

**JSON output:** `Server/tests/pytest/pytest-report.json`

### 5.2 Postman-Newman – live REST API testing

**Prerequisite:** Flask backend must be running. The collection targets `http://127.0.0.1:5001`.

```bash
cd Server/tests/postman_newman
```

Standard run:

```bash
npm test
```

Enhanced report:

```bash
npm run test:enhanced
```

| Output | Description |
|:---|:---|
| `newman-result.json` | Test results for report generation |
| `newman-standard-report.html` | Standard HTML report |
| `newman-enhanced-report.html` | HTML report with charts/analytics |

### 5.3 Playwright – browser end-to-end testing

**Prerequisite:** Flask backend must be running. Playwright verifies navigation, book listing, create/update flows and UI CRUD journeys.

```bash
cd Client
```

Run tests:

```bash
npm test
```

Additional commands:

```bash
npm run test:headed
```

```bash
npm run test:debug
```

```bash
npm run test:ui
```

```bash
npm run test:report
```

**HTML report:** `Client/playwright-report/`

## 6. Generate the Unified Test Report

The report combines Pytest JSON results, Newman JSON results and the formal test plan `Server/tests/Flask_CRUD_TestPlan_44TCs.csv`. It summarizes pass/fail results, failure details, Newman-to-test-case mapping and automation coverage.

Run Pytest and Newman first. Then activate the environment:

```bash
source Server/.venv/bin/activate
```

```bash
cd Server
```

Generate the report:

```bash
python tests/unified_report/test-report-generator.py
```

**Generated report:** `Server/tests/unified_report/comprehensive-test-report.html`

## 7. Recommended Complete Workflow

Use separate terminals for the application and test suites.

```text
┌─────────────────────────────┐
│ Terminal 1 – Flask backend  │
└──────────────┬──────────────┘
               ▼
┌─────────────────────────────┐
│ Terminal 2 – React frontend │
└──────────────┬──────────────┘
               ▼
┌─────────────────────────────┐
│ Terminal 3 – Pytest/Newman  │
└──────────────┬──────────────┘
               ▼
┌─────────────────────────────┐
│ Terminal 4 – Playwright     │
└──────────────┬──────────────┘
               ▼
┌─────────────────────────────┐
│       Unified report        │
└─────────────────────────────┘
```

**Terminal 1 – Flask backend**

```bash
source Server/.venv/bin/activate
```

```bash
cd Server
```

```bash
python app.py
```

**Terminal 2 – React frontend**

```bash
cd Client
```

```bash
npm run dev
```

**Terminal 3 – Pytest**

```bash
python -m pytest Server/tests/pytest/ -v --json-report --json-report-file=Server/tests/pytest/pytest-report.json --tb=short
```

**Terminal 3 – Newman**

```bash
cd Server/tests/postman_newman
```

```bash
npm test
```

**Terminal 4 – Playwright**

```bash
cd Client
```

```bash
npm test
```

After Pytest and Newman complete, generate the unified report using [Section 6](#6-generate-the-unified-test-report).

## 8. Development and Debugging Tools

### tcpdump – Linux network capture

Capture local Flask API traffic on the loopback interface:

```bash
sudo tcpdump -i lo -nn -s0 -A 'tcp port 5001'
```

### Wireshark – packet inspection

1. Select the loopback interface (`lo`).
2. Start capture and exercise the API through the browser or Postman.
3. Filter traffic for the Flask API:

```text
tcp.port == 5001
```

Useful for inspecting HTTP methods, headers, requests/responses and TCP connection issues. HTTPS payloads remain encrypted unless decryption is configured.

### Browser DevTools – frontend/API inspection

Use the browser **Network** tab to inspect API requests, response status, headers, payloads and timing.

### Thunder Client – REST API testing

Use the VS Code extension to send `GET`, `POST`, `PUT` and `DELETE` requests to the Flask API and inspect responses.

### DBeaver and DBMS tools – database inspection

| Tool | Use |
|:---|:---|
| DBeaver | Inspect SQLite database and run SQL |
| `mysql-cli` | MySQL command-line client |
| `psql` | PostgreSQL command-line client |
| pgAdmin | PostgreSQL administration |

SQLite database file:

```text
Server/books.db
```

Example SQL queries:

```sql
SELECT * FROM book;
```

```sql
SELECT * FROM book WHERE id = 1;
```

```sql
SELECT COUNT(*) FROM book;
```

Use DBeaver to verify database changes after performing CRUD operations. The MySQL and PostgreSQL tools are for projects using those DBMSs; this application currently uses SQLite.

## 9. Troubleshooting

| Issue | Action |
|:---|:---|
| `externally-managed-environment` | Activate `Server/.venv`; do not use system `pip` |
| API connection failure | Check Flask is running on port `5001` |
| Missing npm packages | Run `npm ci` in the relevant project directory |
| Chromium missing | Run `npx playwright install chromium` from `Client/` |
| Newman failure | Check dependencies and ensure Flask is running |
| Stale SQLite data | Back up and recreate `Server/books.db` |

### Reset the SQLite database

Stop Flask before deleting the database:

```bash
rm Server/books.db
```

The next application start recreates the database and table. **This permanently deletes locally stored book records.**

## 10. Repository Maintenance

- Do not commit `.venv/` or `node_modules/`.
- Keep `package-lock.json` files committed.
- Do not commit credentials or sensitive configuration.
- Back up SQLite data before resetting it.
- Run automated tests before merging changes.
