# arXiv Triage: Design Documents

System Analysis Practice 1 (Prof. Loke) · Project 1: Automated Literature Triage & arXiv Digest Engine

**Group 4:** Nickholas, Sandrine, Jeffry Tan, Calvin, Surya Kumara

This repository holds the analysis and design of a local NiceGUI app that finds arXiv papers and downloads their PDFs. Its main feature is pasting a paper's reference list and downloading every match. It also supports one-off topic searches by keyword, arXiv category or title. Requirements come from the stakeholder interview with the professor.

## Submission

| # | File | Content |
|---|---|---|
| a | [design/01_problem_brief.md](design/01_problem_brief.md) | Stakeholder interview summary, scope and business rules |
| b | [design/02_use_cases.md](design/02_use_cases.md) | Use case diagram and detailed UC-01 to UC-05 |
| c | `design/diagrams/04_class_diagram.pdf` | Class diagram as an image (generate it with `./render.sh`) |

## All design files

| File | Content |
|---|---|
| [01_problem_brief.md](design/01_problem_brief.md) | Interview summary, scope, changes from the initial assignment, domain rules, open decisions |
| [02_use_cases.md](design/02_use_cases.md) | Use case diagram and descriptions |
| [03_crc_cards.md](design/03_crc_cards.md) | Class responsibilities and collaborators |
| [04_class_diagram.puml](design/04_class_diagram.puml) | Class diagram (PlantUML source) |
| [05_state_diagram.puml](design/05_state_diagram.puml) | DownloadItem lifecycle: READY → FETCHING → SAVED / FAILED |
| [06_sequence_diagrams.puml](design/06_sequence_diagrams.puml) | Paste references (UC-01, UC-05) and search, page, save (UC-02 to UC-04) |
| [07_test_plan.md](design/07_test_plan.md) | Test cases and acceptance tests |
| [AGENTS.md](AGENTS.md) | Implementation contract for building the app from this design |

## Use cases

| ID | Use case |
|---|---|
| UC-01 | Fetch pasted references (primary) |
| UC-02 | Search by topic |
| UC-03 | Save a PDF batch |
| UC-04 | Continue a batch |
| UC-05 | Resolve an ambiguous citation |

## Render the diagrams

After editing a `.puml` file (or the diagram in `design/02_use_cases.md`), regenerate the images. Both scripts check the syntax first and stop at the faulty line if there is an error. Images go to `design/diagrams/`.

### macOS

```bash
brew install plantuml   # once
./render.sh
```

The class diagram is also saved as `design/diagrams/04_class_diagram.pdf`.

### Windows

**One-time setup**

1. Install Java. Open **PowerShell** and run:
   ```powershell
   winget install Microsoft.OpenJDK.21
   ```
   Close PowerShell and open it again, then check with `java -version`.
2. Download `plantuml.jar` from https://plantuml.com/download (the "PlantUML compiled Jar" link).
3. In this repository, create a folder named `tools` and save the file as `tools\plantuml.jar`. It is in `.gitignore`, so it is not committed.

**Each time you want new images**

1. In File Explorer, open this repository folder. Click the address bar, type `powershell` and press Enter.
2. Run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\render.ps1
   ```
3. To make the class diagram PDF: open `design\diagrams\04_class_diagram.png`, press **Ctrl + P**, choose **Microsoft Print to PDF**, and save it as `04_class_diagram.pdf`.

**Problems?**

| Message | Fix |
|---|---|
| `java is not recognized` or `Java not found` | Open a new PowerShell window after installing Java. |
| `plantuml.jar not found` | Check the file is at `tools\plantuml.jar` (not `plantuml-1.2026.x.jar`; rename it). |
| `Cannot find Graphviz` | Install it with `winget install Graphviz.Graphviz`, then open a new PowerShell window. |
| A syntax error with a line number | Fix that line in the `.puml` file and run the script again. |

### Without Java (any OS, needs internet)

These options send the diagram code to the public PlantUML server (plantuml.com), which draws the image. The design files contain no private data, so this is fine for this repository. `render.ps1` and `render.sh` cannot be used without Java.

**Option 1: website (nothing to install)**

1. Open https://www.plantuml.com/plantuml/uml/
2. Open a `.puml` file in a text editor and copy everything from `@startuml` to `@enduml`.
   - For the use case diagram, copy only the block inside `design/02_use_cases.md`.
   - `06_sequence_diagrams.puml` holds **two** diagrams; paste each block separately.
3. Replace the sample code on the website with yours and click **Submit**.
4. Click **PNG** or **SVG** below the image, then right-click the image and choose **Save image as…**
5. For a PDF, open the PNG, press **Ctrl + P** (Windows) or **Cmd + P** (macOS) and choose **Microsoft Print to PDF** or **Save as PDF**.

**Option 2: VS Code in server mode (best for frequent edits)**

1. Install **VS Code** and the **PlantUML** extension by jebbs.
2. Open Settings (**Ctrl + ,**), search for `plantuml render` and set **Plantuml: Render** to **PlantUMLServer**.
3. Check that **Plantuml: Server** is `https://www.plantuml.com/plantuml` (the default).
4. Open a `.puml` file and press **Alt + D** for a live preview that updates on save.
5. To save an image, right-click inside the file, choose **Export Current Diagram** and pick **png**. The image goes to an `out` folder.

### VS Code with Java (offline)

With Java installed, leave **Plantuml: Render** on **Local** and use the same preview and export steps as Option 2.
