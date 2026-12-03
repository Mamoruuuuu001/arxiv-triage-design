# Acceptance & State Machine Test Plan

## 1. Repeatable pytest scenarios

Use controlled adapter responses and temporary folders for these tests. The separate live acceptance walkthrough exercises the production source.

| ID | Use case | Given | When | Then |
| --- | --- | --- | --- | --- |
| TC-01 | UC-01 | A numbered reference section with a wrapped citation and a second citation on one line | Paste and download | Two entries resolve automatically. Each entry shows a completed PDF path in the chosen folder. |
| TC-02 | UC-01 | A versioned ID, a bare ID for a different work and a title/author citation | Resolve all three | The explicit revision, latest revision and unique bibliographic match download respectively. |
| TC-03 | UC-01, UC-05 | One ambiguous reference, one unparseable entry, one unmatched citation and one valid reference | Fetch, then select a candidate for the ambiguous entry | Only the valid reference downloads automatically. Each other entry shows its own outcome. Choosing a candidate downloads exactly that version. |
| TC-04 | UC-01 | Two references resolve to the same exact version | Fetch both | One transfer produces a single PDF. Both entries report its path. |
| TC-05 | UC-01, UC-04 | 43 resolvable entries for different works | Fetch, then press Continue twice | Batches contain 20, 20 and 3. No automatic next batch. All 43 entries have outcomes. |
| TC-06 | UC-02 | Keyword “quantization”, category cs.LG and an author filter | Search with all three, then with category alone | Combined results satisfy each populated field. Category-only search works. Empty criteria prompt for input. |
| TC-07 | UC-02 | Query words “map”, “learning”, “MAP”; title “Learning a map: MAP mapping” | Score and display | Distinct matches are “map” and “learning”; score is 2. “mapping” alone contributes zero. Zero keyword score on a category-only result does not block selection. |
| TC-08 | UC-02–04 | A discovered work has matching v1 and v2 plus a repeated v2 entry | Page through results and save both versions | Each version appears once and has its own file and PDF URL. An older version remains selectable. |
| TC-09 | UC-02, UC-04 | 23 matching version records with mixed-case titles and two identical titles | Search, then request the next page | Pages contain 20 and 3, each sorted by case-insensitive title then versioned ID. There are no repeated or lost rows. |
| TC-10 | UC-03 | 21 distinct versions selected, then 20 selected | Attempt both actions | The first starts zero transfers and reports the limit. The second is accepted. Another independent batch can start immediately. |
| TC-11 | UC-03 | An unusable folder, then a valid folder with an unrelated file | Save to each | Invalid destination prevents transfers. The valid destination receives complete version-specific PDFs and preserves unrelated files. |
| TC-12 | UC-03 | The second transfer in a three-version batch fails midway | Save and retry failed item | First and third are SAVED. Second is FAILED with a reason and no final PDF. Retry moves it through FETCHING to SAVED. |
| TC-13 | UC-03 | An existing complete exact-version PDF and an older revision selected together | Save the batch | Reuse the complete file and fetch the missing revision. Both return usable paths. |
| TC-14 | UC-01, UC-04 | A reference lookup fails temporarily, or a next-page request fails | Retry that reference or page | An error is distinct from no match. Retry fills the missing result and preserves earlier successes. |
| TC-15 | UC-02 | A previous search has results and a pending page | Start a different query, then end the session | New results follow only the new criteria. No saved topic survives the session. Previously downloaded files remain on disk. |
| TC-19 | UC-02 | Titles “Learning Maps” and “Learning Maps from Space” | Search exact title “ learning   MAPS ”, then title words “maps learning” | Exact mode returns the first only. Word mode returns both. Keyword “maps” alongside title words contributes no duplicate count. |
| TC-20 | UC-02, UC-03 | A matching record supplies a title, versioned ID and PDF URL but no authors, abstract or date | Display and download | Title is visible and the exact PDF saves successfully. |
| TC-21 | UC-02–04 | The same version matches topics A and B | Save results for A across two pages, then save the shared version under B | Both pages use A’s folder. B has its own copy. A’s files remain available. |
| TC-22 | UC-01, UC-04, UC-05 | One bibliography has multiple batches and an ambiguous reference | Continue the batch, choose a candidate and retry a failed item | All successful files land in the original bibliography folder. |

## 2. Live NiceGUI acceptance

**TC-16 — Real version retrieval (UC-02, UC-03).** Choose a known multi-version arXiv work. Search using current title words, category and author. Compare displayed versions and exact PDF links with the arXiv record, including an older matching version. Also try a title term unique to an older revision. Record any discovery gap separately from exact-ID lookup success.

**TC-17 — End-to-end bibliography download (UC-01, UC-05).** Run NiceGUI locally with the production arXiv adapter. Paste a real reference section containing one exact older-version ID, one citation without an ID and one reference with no arXiv match. Choose an empty folder and click once. Open the saved PDFs, compare titles and revisions against the input, and verify the unmatched citation is identified. Record input, observed results, destination and date.

**TC-18 — On-demand operation (UC-02, UC-04).** Open the app and leave it idle. Verify no search or download starts until requested. Search a category with more than 20 results. Verify the first page size, alphabetical display and user-initiated continuation.
