## Running ScanTracker

ScanTracker was built in MariaDB and tested using DBeaver.

Open a MariaDB connection in DBeaver and run these files in order
on a fresh database:

1. `Create_tables.sql` creates the database and its three tables.
2. `sample_data.sql` adds the sample/ fictional university enrollment records.
3. `scan_queries.sql` shows the waiting list, retry list, scan history,
   and attempt counts by department.

The ER diagram shows how requests, documents, and scan attempts are linked.