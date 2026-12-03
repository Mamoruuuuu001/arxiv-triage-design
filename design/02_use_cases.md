# Use Case Model

## 1. Use case diagram

```plantuml
@startuml
left to right direction
actor Reader
actor "arXiv API" as Source <<system>>
rectangle "arXiv PDF downloader" {
 usecase "UC-01 Fetch pasted references" as Ref
 usecase "UC-02 Search by topic" as Search
 usecase "UC-03 Save PDF batch" as Save
 usecase "UC-04 Continue a batch" as Next
 usecase "UC-05 Resolve an ambiguous citation" as Choose
}
Reader --> Ref
Reader --> Search
Reader --> Save
Reader --> Next
Reader --> Choose
Ref ..> Save : <<include>>
Choose ..> Save : <<include>>
Next ..> Ref : <<extend>>
Next ..> Search : <<extend>>
Choose ..> Ref : <<extend>>
Ref -- Source
Search -- Source
Save -- Source
Next -- Source
@enduml
```

- **Reader** (primary actor) uses the local NiceGUI application.
- **arXiv API** (secondary actor) is an external system that returns paper metadata and PDFs.
- `<<include>>`: fetching references and resolving a citation always save PDFs through UC-03.
- `<<extend>>`: UC-04 optionally continues a reference list or a topic search; UC-05 optionally extends UC-01 when a citation is ambiguous.

## 2. Detailed use cases

**Primary actor for all cases:** Any reader using the local NiceGUI application.

### UC-01 — Fetch pasted references (primary)

**Preconditions:** A reference section is available and a destination folder is selected for the bibliography. Reuse it for all subsequent actions on that list.

1. Paste the section and click **Find and download**. Accept numbered entries with wrapped lines or one complete reference per line.
2. Split the text into entries, preserve their order and take the first 20. Resolve each against live arXiv using the rules in the brief.
3. Automatically send unique, confidently resolved versions to UC-03. Display one outcome per input reference with its saved path, possible matches, missing match or failure reason.
4. Offer **Continue** when entries remain. Show repeated references with the same saved path.

**Extensions:** Blank input prompts the reader to paste references. Unparseable entries remain visible for correction. Ambiguous entries wait for UC-05. An API error keeps the affected entry available for retry.

### UC-02 — Search by topic

**Precondition:** The one-time search form is open.

1. Enter keywords, categories, an optional author, or a title. For title searches select **Exact title** or **Title words**. Title alone is sufficient. Submit the search.
2. Query arXiv, resolve matching versions and display up to 20 rows in alphabetical title order. Lead each row with its title. Show versioned ID, matched words, count and a selection control. Optional authors, abstract and date may be absent.
3. Triage by selecting versions. Choose or create a dedicated topic folder on the first download and invoke UC-03. Reuse that folder across this search. Request the next page using UC-04.

**Extensions:** Empty criteria prompt for input. No matches produce an empty list. Source failures show a retry action. A new query starts a fresh search with its own topic destination. A paper found under two topics can be saved in each folder.

### UC-03 — Save a PDF batch

**Preconditions:** A destination and one or more resolved versions are available.

1. Remove exact duplicate versions and validate the batch size and destination.
2. For each version, retrieve its exact PDF into a temporary file and publish the completed file in the chosen folder. Reuse an existing, confirmed completed copy of the same version.
3. Report the outcome and local path for each version.

**Extensions:** An oversized selection or unusable destination stops the batch before transfers. A transfer or file-write failure marks only that item failed. Retry failed items without repeating completed transfers.

### UC-04 — Continue a batch

**Precondition:** More topic results or pasted references remain in the current session.

1. Click **Next page** for a topic search or **Continue** for pasted references.
2. Resume at the next unprocessed entry or version. Topic paging displays results. Reference continuation automatically downloads the next resolved batch.
3. Disable continuation when exhausted.

**Extensions:** A failed page fetch preserves the continuation position for retry.

### UC-05 — Resolve an ambiguous citation

**Precondition:** A pasted entry has multiple plausible works.

1. Review candidate titles and versioned IDs, plus authors and years when available.
2. Select the intended match. Download its PDF through UC-03 and update the original entry’s result.

**Extension:** Leaving the entry unresolved preserves its candidate list and writes no file.
