# CRC Cards — Class, Responsibility, Collaborator

| Class | Knows | Does | Collaborators |
| --- | --- | --- | --- |
| ResearchTopic | Current keywords, categories, optional author filters, title and title-match mode | Validates and normalizes one search (UC-02) | PaperService, ArxivClient |
| ArxivPaper | Versioned ID, title, categories, exact PDF URL and optional bibliographic metadata | Identifies one selectable paper version (UC-01–03, UC-05) | ArxivClient, PdfStore |
| RelevanceScorer | Title token matching rule | Returns distinct words matched from keyword and title inputs, and their count (UC-02) | ResearchTopic, ArxivPaper |
| ReferenceResolver | Entry boundaries, identifier and bibliographic matching rules | Splits pasted text and distinguishes resolved, ambiguous and missing matches (UC-01, UC-05) | ArxivClient, ArxivPaper |
| DownloadItem | Paper, transfer status, path or error | Tracks start, completion, failure and retry (UC-03) | ArxivPaper, PaperService |
| PaperService | Current query, topic folder, bibliography folder, continuation, pending references, candidate mappings and outcomes | Coordinates five use cases and enforces the batch limit | All domain classes and adapters |
| ArxivClient (adapter) | Live search and version lookup | Returns version-specific records and reference candidates (UC-01, UC-02, UC-04) | ResearchTopic, ArxivPaper |
| PdfStore (adapter) | Local destination and completed files in the selected destination | Validates folder, retrieves an exact PDF and publishes or reuses a completed file (UC-03) | ArxivPaper |
