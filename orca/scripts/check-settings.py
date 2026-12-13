"""Compare the selected local Orca settings with the active profile."""

import json
import os
from pathlib import Path
import sqlite3
import subprocess

cli = os.environ.get("ORCA_CLI_COMMAND") or "orca"
status = json.loads(subprocess.check_output([cli, "agent", "hooks", "status", "--json"]))
profile = Path(status["result"]["settingsPath"])
expected = Path(__file__).resolve().parents[1] / "settings.json"

with sqlite3.connect(profile.as_uri() + "?mode=ro", uri=True) as db:
    differences = db.execute("""
        SELECT fullkey, CASE WHEN type IN ('true', 'false') THEN type ELSE json_quote(atom) END
        FROM json_tree(?)
        WHERE type NOT IN ('object', 'array')
          AND json_extract((SELECT payload FROM profile_state_documents
                            WHERE domain = 'settings'), fullkey) IS NOT atom
    """, (expected.read_text(),)).fetchall()

if differences:
    for key, value in differences:
        print(f"{key[2:]} should be {value}")
    raise SystemExit(1)
print("Orca settings match.")
