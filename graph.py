"""Knowledge representation: turn the CSVs into a graph, and move it to/from Neo4j."""
import csv, os
from pathlib import Path

DATA = Path(__file__).parent / "data"

def rows(name):
    with open(DATA / f"{name}.csv", encoding="utf-8-sig") as f:
        for r in csv.DictReader(f):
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
        for v in (values or "").split(";"):
            if v.strip():
                edges[(src, rel, node(label, v.strip()))] = props or {}

    def part(label, r):
        return node(label, r["id"], r)

    for r in rows("cpu"):
        p = part("CPU", r)
        link(p, "USES_SOCKET", "Socket", r.get("socket"))
        link(p, "OF_GENERATION", "CpuGeneration", r.get("generation"))
    for r in rows("motherboard"):
        p = part("Motherboard", r)
        link(p, "HAS_SOCKET", "Socket", r.get("socket"))
        link(p, "SUPPORTS_MEMORY", "MemoryType", r.get("memory_type"))
        link(p, "HAS_FORM_FACTOR", "FormFactor", r.get("form_factor"))
        link(p, "HAS_CHIPSET", "Chipset", r.get("chipset"))
    for r in rows("chipset_support"):
        link(node("Chipset", r["chipset"]), "SUPPORTS", "CpuGeneration", r["generation"],
             {"needsBiosUpdate": r["needs_bios_update"].lower() == "true"})
    for r in rows("m2_slots"):
        s = node("M2Slot", f'{r["motherboard_id"]}-{r["slot"]}', {"slot": r["slot"]})
        edges[(f'Motherboard:{r["motherboard_id"]}', "HAS_M2_SLOT", s)] = {}
        link(s, "ACCEPTS_INTERFACE", "SsdInterface", r.get("interfaces"))
        link(s, "ACCEPTS_SIZE", "M2Size", r.get("sizes"))
    for r in rows("ram"):
        link(part("RAM", r), "IS_TYPE", "MemoryType", r.get("memory_type"))
    for r in rows("gpu"):
        part("GPU", r)
    for r in rows("psu"):
        link(part("PSU", r), "HAS_PSU_FORM_FACTOR", "PsuFormFactor", r.get("type"))
    for r in rows("case"):
        p = part("Case", r)
        link(p, "FITS_FORM_FACTOR", "FormFactor", r.get("form_factors"))
        link(p, "FITS_PSU", "PsuFormFactor", r.get("psu_form_factors"))
        link(p, "FITS_RADIATOR", "RadiatorSize", r.get("radiator_sizes"))
    for r in rows("ssd"):
        p = part("SSD", r)
        link(p, "USES_INTERFACE", "SsdInterface", r.get("ssd_interface"))
        link(p, "HAS_SIZE", "M2Size", r.get("form_factor", "").replace("M.2-", ""))
    for r in rows("cooler"):
        p = part("Cooler", r)
        link(p, "SUPPORTS_SOCKET", "Socket", r.get("sockets"))
        if r.get("cooler_type") == "liquid":
            link(p, "HAS_RADIATOR", "RadiatorSize", r.get("size"))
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
