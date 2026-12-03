# Architectural & Modeling Contract

Build a local NiceGUI application for on-demand literature search and PDF downloading. Give the pasted-reference workflow the first screen and the first acceptance demonstration.

1. Implement the responsibilities in [the CRC cards](design/03_crc_cards.md) and public operations in [the class diagram](design/04_class_diagram.puml). Keep the search inputs, candidates and continuation position in the current session. Save topic-search PDFs in one folder per topic and reuse that destination for subsequent batches. For pasted references, use the destination chosen for that bibliography.
2. Implement the five [use cases](design/02_use_cases.md). Connect production search, reference resolution and PDF retrieval to live arXiv. Keep network and file operations in adapters so tests can supply deterministic responses.
3. Enforce the batch limit in the service as well as the UI. Treat an exact versioned identifier as the unit of selection and download.
4. Enforce [the download state machine](design/05_state_diagram.puml) and follow [the interaction diagrams](design/06_sequence_diagrams.puml). Publish a file only after a successful transfer. Track each reference and each transfer separately so one failure cannot hide another success.
5. Support exact-title and title-word searches as specified in the brief. Display the title even when optional bibliographic fields are missing. Triage is the reader’s selection of versions to download.
6. Apply the interview scope and the labeled design decisions in [the brief](design/01_problem_brief.md). Refer to use case and test IDs in implementation docstrings. Verify domain behavior with pytest and exercise the real integration using [the acceptance plan](design/07_test_plan.md).
