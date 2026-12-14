import os
import streamlit as st
import graph, rules

st.set_page_config(
    page_title="PC Compatibility Studio",
    page_icon="🛠️",
    layout="wide",
    initial_sidebar_state="expanded",
)

# Subtle styling for cards and status pills
st.markdown(
    """
    <style>
    .block-container { padding-top: 1.5rem; padding-bottom: 2rem; }
    div[data-testid="stMetric"] {
        background-color: rgba(128, 128, 128, 0.08);
        border: 1px solid rgba(128, 128, 128, 0.2);
        padding: 0.75rem 1rem;
        border-radius: 0.6rem;
    }
    </style>
    """,
    unsafe_allow_html=True,
)


@st.cache_resource(show_spinner="Loading PC hardware knowledge graph...")
def load_kg():
    return rules.KG(graph.build() if os.getenv("OFFLINE") else graph.pull())


try:
    kg = load_kg()
except Exception as e:
    st.error(
        f"Cannot read Neo4j ({e!r}). Start the database, set `NEO4J_PASSWORD`, "
        "then run `python graph.py`."
    )
    st.stop()

ICONS = {
    "ok": "✅ Compatible",
    "warning": "⚠️ Warning",
    "unknown": "❔ Unknown",
    "fail": "❌ Incompatible",
}

SHORT_ICONS = {
    "ok": "✅ OK",
    "warning": "⚠️ Warning",
    "unknown": "❔ Unknown",
    "fail": "❌ Fail",
}


def reset_build():
    for kind in rules.SINGLE:
        st.session_state[f"single_{kind}"] = None
    for i in (1, 2):
        st.session_state[f"ram_{i}"] = None
    for i in (1, 2, 3):
        st.session_state[f"ssd_{i}"] = None


# --- Sidebar: Component Configurator ---
with st.sidebar:
    st.header("🧩 Build Configurator")
    st.caption(
        "Mode: **Offline**"
        if os.getenv("OFFLINE")
        else "Mode: **Neo4j Live Graph**"
    )

    col_reset, col_reload = st.columns(2)
    with col_reset:
        st.button("🗑️ Clear Build", on_click=reset_build, use_container_width=True)
    with col_reload:
        if st.button("🔄 Reload KG", use_container_width=True):
            st.cache_resource.clear()
            st.rerun()

    st.divider()
    st.subheader("Core Components")

    def pick(kind, label, key):
        return st.selectbox(
            label,
            [None] + kg.parts(kind),
            key=key,
            format_func=lambda u: kg.label(u) if u else "— Select —",
        )

    build = {}
    for kind in rules.SINGLE:
        build[kind] = pick(kind, kind, f"single_{kind}")

    st.divider()
    st.subheader("Memory & Storage")
    build["RAM"] = [
        x for x in (pick("RAM", f"RAM Kit {i}", f"ram_{i}") for i in (1, 2)) if x
    ]
    build["SSD"] = [
        x for x in (pick("SSD", f"SSD Drive {i}", f"ssd_{i}") for i in (1, 2, 3)) if x
    ]

# --- Main Workspace ---
st.title("🖥️ PC Compatibility Checker")
st.caption("Select parts in the sidebar to validate hardware rules, inspect graph facts, and test part swaps.")

selected_items = [
    (k, u)
    for k, v in build.items()
    for u in (v if isinstance(v, list) else [v])
    if u
]

# Active Build Summary Strip
if selected_items:
    with st.expander(f"📋 Current Build Summary ({len(selected_items)} parts selected)", expanded=True):
        cols = st.columns(min(len(selected_items), 4))
        for idx, (category, uid) in enumerate(selected_items):
            with cols[idx % 4]:
                st.markdown(f"**{category}**  \n{kg.label(uid)}")

results = rules.check(kg, build)

if not results:
    st.info("👈 Select at least **two related parts** (such as a CPU and a motherboard) in the sidebar to begin validation.")
    st.stop()

overall = rules.verdict(results)
baseline_verdict = rules.baseline(kg, build)
ok_count = sum(1 for _, status, _ in results if status == "ok")
issue_count = sum(1 for _, status, _ in results if status in ("fail", "warning"))

# KPI Row
m1, m2, m3, m4 = st.columns(4)
m1.metric("Overall Verdict", ICONS[overall])
m2.metric("Socket-Only Baseline", SHORT_ICONS[baseline_verdict])
m3.metric("Passed Rules", f"{ok_count} / {len(results)}")
m4.metric("Issues / Warnings", issue_count)

# Verdict Banner
if overall == "ok":
    st.success("All evaluated compatibility checks passed for this configuration.")
elif overall == "warning":
    st.warning("This build works with caveats—review the warnings below.")
elif overall == "unknown":
    st.info("Some compatibility rules could not be confirmed with the current graph data.")
else:
    st.error("Compatibility conflict detected! Check the issues or suggested replacements below.")

# Organized Tabs
tab_checks, tab_swaps, tab_graph = st.tabs(
    [
        f"🔍 Rule Checks ({len(results)})",
        "🔁 Replacement Finder",
        "🕸️ Knowledge Graph",
    ]
)

with tab_checks:
    status_filter = st.radio(
        "Filter checks:",
        ["All", "Issues Only", "Passed Only"],
        horizontal=True,
        label_visibility="collapsed",
    )

    filtered = results
    if status_filter == "Issues Only":
        filtered = [r for r in results if r[1] != "ok"]
    elif status_filter == "Passed Only":
        filtered = [r for r in results if r[1] == "ok"]

    if not filtered:
        st.caption("No checks match the selected filter.")
    else:
        st.dataframe(
            [
                {
                    "Rule / Check": check_name,
                    "Status": SHORT_ICONS[status],
                    "Explanation": reason,
                }
                for check_name, status, reason in filtered
            ],
            use_container_width=True,
            hide_index=True,
        )

with tab_swaps:
    if overall != "fail":
        st.success("No replacements needed—your current build has no failing checks.")
    else:
        swaps = rules.replacements(kg, build)
        if not swaps:
            st.warning("No single-part swap in the current dataset resolves every conflict.")
        else:
            st.markdown("These single-part swaps resolve all compatibility failures:")
            st.dataframe(
                [
                    {
                        "Category": part_kind,
                        "Current Part": current_label,
                        "Suggested Replacement": replacement_label,
                        "New Verdict": SHORT_ICONS[new_verdict],
                    }
                    for part_kind, current_label, replacement_label, new_verdict in swaps
                ],
                use_container_width=True,
                hide_index=True,
            )

with tab_graph:
    chosen = [u for _, u in selected_items]
    for uid in list(chosen):
        chosen += sorted(kg.to(uid, "HAS_CHIPSET") | kg.to(uid, "HAS_M2_SLOT"))

    name = lambda u: kg.label(u).replace('"', "'")
    dot = [
        f'"{name(a)}" -> "{name(b)}" [label="{rel}"];'
        for (a, rel, b) in kg.edges
        if a in chosen
    ]

    if dot:
        st.graphviz_chart(
            'digraph { rankdir=LR; node [shape=box, style="rounded,filled", fillcolor="#f8f9fa"]; '
            + " ".join(dot)
            + " }",
            use_container_width=True,
        )
    else:
        st.caption("No outgoing graph relationships found for the selected parts.")