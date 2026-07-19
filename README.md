# 🌌 Celestial Bodies Relational Database

A fully normalized, relational database mapping out our cosmic neighborhood. Built using **PostgreSQL** and **SQL** as part of the freeCodeCamp Relational Database Certification.

## 🚀 Skills Demonstrated
* Relational Database Design & Schema Architecture
* Primary Key and Foreign Key constraints (`1:M` and `M:N` nesting)
* Data Integrity Enforcement (`NOT NULL`, `UNIQUE`, `SERIAL`)
* Advanced Data Type management (`INT`, `NUMERIC`, `VARCHAR`, `TEXT`, `BOOLEAN`)

## 📊 Database Architecture
The database consists of **5 interconnected tables** mapped out in a strict top-down parental hierarchy:

1. **Galaxy** ➡️ Core cluster table (Tracks size, distance, and habitability).
2. **Star** ➡️ Foreign key linked to `Galaxy` (Tracks spectral class and luminosity).
3. **Planet** ➡️ Foreign key linked to `Star` (Tracks orbits, planetary rings, and mass).
4. **Moon** ➡️ Foreign key linked to `Planet` (Tracks physical radius and discovery history).
5. **Comet** ➡️ Custom junction-adjacent table linked to `Star` (Tracks eccentric solar orbits).

## 🛠️ How to Rebuild This Database Locally
If you want to pull this project down and run it on your local PostgreSQL engine:

1. Clone this repository or download the `universe.sql` file.
2. In your local terminal, initialize a blank database:
   ```sql
   CREATE DATABASE universe;
   ```
3. Restore the schema and data from the root folder:
   ```bash
   psql -U postgres < universe.sql
   ```
<img width="1400" height="462" alt="image" src="https://github.com/user-attachments/assets/56ccb78d-a55f-47db-a57b-08ffa97d4ae6" />
