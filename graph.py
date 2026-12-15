"""Knowledge representation: turn the CSVs into a graph, and move it to/from Neo4j.
Columns follow the proposal (v12): property columns become node properties,
link columns become relationships to shared nodes.
The CSVs use ';' between columns and '|' between the values of a list inside one cell."""
import csv, os
from pathlib import Path

DATA = Path(__file__).parent / "data"

# label: (csv file, property columns, {link column: (relationship, shared label)})
PARTS = {
    "CPU": ("cpu", ["id", "name", "tdp"],
            {"socket": ("USES_SOCKET", "Socket"), "generation": ("OF_GENERATION", "CpuGeneration")}),
    "Motherboard": ("motherboard", ["id", "name", "memorySlots", "maxMemory"],
                    {"socket": ("HAS_SOCKET", "Socket"), "chipset": ("HAS_CHIPSET", "Chipset"),
                     "memoryType": ("SUPPORTS_MEMORY", "MemoryType"), "formFactor": ("HAS_FORM_FACTOR", "FormFactor")}),
    "RAM": ("ram", ["id", "name", "speed", "sticks", "stickSize"], {"memoryType": ("IS_TYPE", "MemoryType")}),
    "GPU": ("gpu", ["id", "name", "chipset", "length", "thickness", "power", "requiredSystemPower", "sockets6pin",
                    "sockets8pin", "sockets16pin", "min16pinWatts", "adapter8pin"], {}),
    "PSU": ("psu", ["id", "name", "wattage", "length", "plugs6pin", "plugs8pin", "plugs16pin", "watts16pin"],
            {"psuFormFactor": ("HAS_PSU_FORM_FACTOR", "PsuFormFactor")}),
    "Case": ("case", ["id", "name", "type", "maxGpuLength", "maxGpuThickness", "maxCoolerHeight", "maxPsuLength",
                      "maxGpuLengthRemoved", "gpuRemovablePart", "maxPsuLengthRemoved", "psuRemovablePart"],
             {"formFactors": ("FITS_FORM_FACTOR", "FormFactor"), "psuFormFactors": ("FITS_PSU", "PsuFormFactor"),
              "radiatorSizes": ("FITS_RADIATOR", "RadiatorSize")}),
    "SSD": ("ssd", ["id", "name", "capacity"],
            {"interface": ("USES_INTERFACE", "SsdInterface"), "size": ("HAS_SIZE", "M2Size")}),
    "Cooler": ("cooler", ["id", "name", "type", "height"],
               {"sockets": ("SUPPORTS_SOCKET", "Socket"), "radiatorSize": ("HAS_RADIATOR", "RadiatorSize")}),
}

def value(v):
    """CSV text -> int, float or text, so Neo4j stores numbers as numbers."""
    for cast in (int, float):
        try:
            return cast(v)
        except ValueError:
            pass
    return v

def rows(name):
    with open(DATA / f"{name}.csv", encoding="utf-8-sig") as f:
        for r in csv.DictReader(f, delimiter=";"):
            yield {k: v.strip() for k, v in r.items() if v and v.strip()}

def build():
    """Return (nodes, edges): nodes[uid] = (label, props); edges = {(src, rel, dst): props}."""
    nodes, edges = {}, {}

    def node(label, key, props=None):
        uid = f"{label}:{key}"
        nodes.setdefault(uid, (label, {"name": key}))
        nodes[uid][1].update(props or {})
        return uid

    def link(src, rel, label, values, props=None):
        for v in (values or "").split("|"):
            if v.strip():
                edges[(src, rel, node(label, v.strip()))] = props or {}

    for label, (file, props, links) in PARTS.items():
        for r in rows(file):
            p = node(label, r["id"], {k: value(r[k]) for k in props if k in r})
            for col, (rel, shared) in links.items():
                link(p, rel, shared, r.get(col))
    for r in rows("chipset_support"):
        link(node("Chipset", r["chipset"]), "SUPPORTS", "CpuGeneration", r["generation"],
             {"needsBiosUpdate": r["needsBiosUpdate"].lower() == "true"})
    for r in rows("m2_slots"):
        s = node("M2Slot", f'{r["motherboardId"]}-{r["name"]}')
        nodes[s][1]["name"] = r["name"]                     # M2Slot(name), e.g. M2_1
        edges[(f'Motherboard:{r["motherboardId"]}', "HAS_M2_SLOT", s)] = {}
        link(s, "ACCEPTS_INTERFACE", "SsdInterface", r.get("interfaces"))
        link(s, "ACCEPTS_SIZE", "M2Size", r.get("sizes"))
    return nodes, edges

def driver():
    from neo4j import GraphDatabase
    return GraphDatabase.driver(
        os.getenv("NEO4J_URI", "neo4j://localhost:7687"),
        auth=(os.getenv("NEO4J_USER", "neo4j"), os.environ["NEO4J_PASSWORD"]))

def push():
    nodes, edges = build()
    with driver() as d:
        d.execute_query("CREATE CONSTRAINT entity_uid IF NOT EXISTS "
                        "FOR (n:Entity) REQUIRE n.uid IS UNIQUE")
        d.execute_query("MATCH (n:Entity) DETACH DELETE n")  # reload from scratch
        for uid, (label, props) in nodes.items():
            d.execute_query(f"CREATE (n:Entity:{label}) SET n = $p", p={**props, "uid": uid})
        for (a, rel, b), props in edges.items():
            d.execute_query(f"MATCH (a:Entity {{uid:$a}}), (b:Entity {{uid:$b}}) "
                            f"CREATE (a)-[r:{rel}]->(b) SET r = $p", a=a, b=b, p=props)
    print(f"Loaded {len(nodes)} nodes and {len(edges)} relationships")

def pull():
    with driver() as d:
        ns = d.execute_query("MATCH (n:Entity) RETURN n.uid AS uid, "
             "[l IN labels(n) WHERE l <> 'Entity'][0] AS label, properties(n) AS p").records
        es = d.execute_query("MATCH (a:Entity)-[r]->(b:Entity) RETURN a.uid AS a, "
             "type(r) AS rel, b.uid AS b, properties(r) AS p").records
    return ({x["uid"]: (x["label"], x["p"]) for x in ns},
            {(x["a"], x["rel"], x["b"]): x["p"] for x in es})

if __name__ == "__main__":
    push()
