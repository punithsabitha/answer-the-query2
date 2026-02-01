import sqlite3
import pandas as pd

db_path = "nba.sqlite"

conn = sqlite3.connect(db_path)
print("Database connected")

tables = pd.read_sql("""
SELECT name FROM sqlite_master
WHERE type='table';
""", conn)
print("Tables in database:")
print(tables)

team = pd.read_sql("SELECT * FROM Team;", conn)
print("Team table preview:")
print(team.head())

print("Team table columns:")
print(team.columns)

query = """
SELECT
d.team_id,
COUNT(DISTINCT d.player_id) AS total_players
FROM Draft d
GROUP BY d.team_id
ORDER BY total_players DESC
LIMIT 10;
"""

top_teams = pd.read_sql(query, conn)
print("Top 10 NBA teams by drafted players:")
print(top_teams)

merged = top_teams.merge(team, on="team_id", how="left")
print("Top teams with names:")
print(merged[["team_name","total_players"]])

print("Result shape:")
print(merged.shape)

conn.close()
print("Connection closed")
