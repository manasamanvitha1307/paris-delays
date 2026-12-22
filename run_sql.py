import duckdb, sys

con = duckdb.connect("paris.duckdb")
sql = open(sys.argv[1], encoding="utf-8").read()
for stmt in [s.strip() for s in sql.split(";") if s.strip()]:
    result = con.sql(stmt)
    if result is not None:
        print(result)