# Problem Brief — Automated Literature Triage & arXiv Digest Engine

## 1. Stakeholder interview summary

Students, lab members and other readers currently find and download papers one at a time [1]. Their priority is to paste a bibliography, choose a destination and obtain the corresponding PDFs [8–9]. They also need occasional searches by keyword, arXiv category and author [2]. This brief combines the earlier interview notes (bracketed numbers) with the one-page Interview_Summary.pdf (sections 1–8). The PDF adds title search, topic folders and clarification of open decisions.

## 2. System scope

| Area | Interview outcome |
| --- | --- |
| Sources and timing [1–2] | Query the real arXiv API on demand across subject areas. |
| Reference ingestion [9] | Accept a pasted reference section, resolve entries and automatically download matching papers into the selected folder. |
| Topic search [2–3, 6] | Accept keywords and categories as one-time topic inputs, plus exact-title or title-word search. Retain author filtering as an optional input from the earlier notes. Use the title as the primary listing field. Authors, abstract and publication date are optional display fields. Show matching words and distinct matching versions, including older versions. Allow the reader to select versions to download. |
| Results [7, 9] | Use simple word-match counts. Alphabetical display is sufficient. |
| Batching [2, 4] | Limit each action to 20–30 files. Let the reader request subsequent batches. |
| Exclusions [2, 3, 5, 8] | Full-text search, AI summaries, scheduled email/chat digests, login, sharing, and saved subscriptions. |

### Changes from the initial assignment

| Initial design | Interview-led decision |
| --- | --- |
| Daily quota per saved topic | Apply the limit to each user action. Topics expire with the search session. |
| ReadingQueueItem with five reading stages | Model only the brief download lifecycle. Triage means selecting papers for download. Annotation and manual archival are outside the core workflow. |
| Configurable threshold and automatic archive | The professor left the numeric threshold to the team (PDF §4). Proposed default: no score cutoff. Automatic archival and re-scoring remain unspecified. Current acceptance covers word counts and permits downloading every returned match. |
| BibtexExporter and verification guard | The interview prioritized **reference ingestion**. Citation export and its verification rule remain unconfirmed and are deferred. |
| Relevance-ranked digest and subscription board | Provide on-demand search results and a per-batch download report. |

If the course requires the initial invariants or named classes independently of stakeholder preference, these differences require instructor review.

## 3. Domain rules and implementation decisions

- **Batch boundary.** Adopt 20, the lower end of the requested range. A search page contains at most 20 distinct versioned results. A reference action processes up to 20 input entries and writes at most 20 PDFs. A selection exceeding 20 distinct versions is rejected before transfer. Further batches require a user action.
- **Search semantics (proposed).** Require at least one populated field. Allow a title-only search or any combination of supported fields. Combine populated fields with AND. Within keyword, category or author fields, accept any matching value. Exact-title mode compares the complete title after case-folding and whitespace normalization. Title-word mode requires all entered whole words in any order. Search keyword tokens in titles, category codes in category metadata and author inputs in author metadata. Compare case-insensitively. Display the distinct matching words from the keyword and title inputs combined, counting overlaps once. Repeat occurrences count once. Sort each displayed page by title, then versioned ID.
- **Versions.** Keep distinct revision IDs and version-specific PDF links. Collapse exact duplicate IDs within a batch. For each work discovered by the topic query, resolve its available revisions and apply the criteria to each revision’s metadata. Carry pending versions into the next page. Earlier-only titles of works absent from the source query are a live integration coverage question (TC-16).
- **Reference resolution (proposed).** Prefer an explicit versioned arXiv ID. A bare ID selects the latest version. Otherwise require a unique normalized title match consistent with author/year when supplied. Multiple revisions of the same matching work default to its latest matching revision. Report multiple plausible works for user selection, missing matches as unresolved and service failures as retryable. Preserve the mapping from each pasted entry to its outcome.
- **Delivery (proposed).** Run NiceGUI locally. Before downloading topic results, the reader selects or creates a dedicated folder for that topic. Reuse it for subsequent pages in the same search. A new topic prompts for its own folder. The same version may appear and be saved under both topics. Check existing copies within the current destination. For a pasted bibliography, choose one destination and retain it for continuation, retry and ambiguity resolution. Use version-specific filenames, replacing a legacy ID’s slash with an underscore. Reuse an already completed identical version in that folder. Preserve existing unrelated files. Keep partial transfers out of the final filenames. Continuation lasts for the current session.

## 4. Open decisions from the interview PDF

| Question | Working behavior for this design |
| --- | --- |
| Which relevance threshold should the team use? | Apply no minimum score by default. A score helps readers select papers. |
| Are annotation and BibTeX export required for the course? | Treat both as optional extensions pending clarification. Reference-list ingestion is core. |
| How should the app handle references outside arXiv? | Proposed fallback: report the entry as “No arXiv match” and continue downloading resolved entries. External-source retrieval remains undecided. |

## 5. Target tech stack

Python 3.11+, NiceGUI, pytest, the arXiv API and local PDF storage. The API accepts a version suffix for an exact revision and a bare identifier for the latest revision. [arXiv API manual, §5.1.1](https://info.arxiv.org/help/api/user-manual.html#511-a-note-on-article-versions)
