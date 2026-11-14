#!/usr/bin/env python3
import json, pathlib
data = json.loads(pathlib.Path("campaign/nexus_rebellion.json").read_text(encoding="utf-8"))
themes, arenas = data["board_themes"], set(data["battle_arenas"])
assert len(data["missions"]) == 5
seen = set()
for mission in data["missions"]:
    qid = mission["quest_id"]
    assert qid not in seen, f"duplicate quest id: {qid}"
    seen.add(qid)
    board = mission["board"]
    assert board["theme"] in themes and board["todIndex"] in themes[board["theme"]], (qid, board)
    assert mission["arena_pool"] and set(mission["arena_pool"]) <= arenas, (qid, mission["arena_pool"])
    assert len(mission["encounters"]) >= 3, qid
    assert sum(1 for e in mission["encounters"] if e["boss"]) == 1 and mission["encounters"][-1]["boss"], qid
    for encounter in mission["encounters"]:
        assert encounter["character"] and encounter["label"], qid
print(f"Validated {len(data['missions'])} missions; board themes, TODs, arena pools and boss flags are valid.")
