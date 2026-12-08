# Obsidian Automation Project Summary

## Overview

This R-based project provides a comprehensive automation system for managing and enhancing **Obsidian vaults**. It leverages AI models (Gemini and LM Studio) to perform intelligent operations on markdown notes, including summarization, YAML frontmatter generation, PDF export, and index creation.

The project is structured into two main components:
- **Main Scripts** (`R/` folder): Standalone scripts for specific tasks and system setup
- **Functions** (`functions/` folder): Reusable functions that operate on Obsidian vault folders

---

## Main Scripts (R/)

### 1. `SETUP.R`
**Purpose:** Project initialization and environment setup

**Key Operations:**
- Git repository management (`usethis::use_git()`, `use_github()`)
- Package installation for external R packages
- Terminal management for LM Studio and opencode AI assistant
- Media display utilities for screenshots and images

---

### 2. `Obsidian.R`
**Purpose:** Main orchestration script that automates systematic operations on Obsidian vaults

**Key Operations:**
1. **YAML Frontmatter Generation** - Creates default templates for all notes
2. **AI Summarization** - Generates summaries using Gemini or LM Studio
3. **Index Generation** - Creates wikilink indexes for each vault folder
4. **Frontmatter Insertion** - Adds YAML frontmatter to notes (if missing)
5. **HTML to Markdown Conversion** - Converts HTML files using Pandoc
6. **Blank Line Insertion** - Forces note refresh in Obsidian UI
7. **PDF Generation** - Creates PDF exports of all notes
8. **Topic Recommendations** - Suggests new topics for study progression
9. **New Note Creation** - AI-generated explanatory notes on specific topics

---

### 3. `opencode_describe_image.R`
**Purpose:** AI-powered image description

**Key Operations:**
- Uses LM Studio to describe images in the `images/` folder
- Outputs descriptions to `opencode_answer.md`

---

### 4. `opencode_analyze_project.R`
**Purpose:** Project analysis and summarization via opencode AI assistant

**Key Operations:**
- Reads prompts from `prompts/opencode_analyze_project.txt`
- Sends analysis request to opencode terminal
- Compares old vs new project summaries using diff viewer

---

### 5. `opencode_access_context7.R`
**Purpose:** MCP Context7 connection testing

**Key Operations:**
- Tests MCP server connectivity
- Reads prompts from `prompts/opencode_test_context7.txt`
- Executes commands in opencode terminal

---

## Functions (functions/)

### File Management Functions

#### `GetObsidianNotes(folder, include_index = FALSE)`
Returns a list of markdown files in an Obsidian vault folder, excluding the index file.

#### `GetObsidianIndex(folder)`
Returns the path to the index file for a given vault folder.

---

### YAML Frontmatter Functions

#### `GenerateYAMLfrontmatter(folder)`
Creates YAML frontmatter templates based on a template file (`yaml/template.yaml`), replacing `$folder_name` placeholder with the actual folder name.

#### `InsertYAMLfrontmatter(folder)`
Inserts YAML frontmatter at the beginning of notes that don't already have it. Skips notes with existing frontmatter.

#### `RemoveYAMLfrontmatter(folder)`
Removes existing YAML frontmatter from notes, stopping at the `<!-- END -->` comment marker.

---

### Filename Prefix Functions

#### `InsertPrefix(folder)`
Adds a folder prefix to note filenames (e.g., `python/` becomes `python note.md`).

#### `RemovePrefix(folder)`
Removes folder prefix from note filenames.

---

### Content Modification Functions

#### `InsertBlankLine(folder)`
Appends a blank line to the end of each note in a vault folder, useful for forcing Obsidian UI refresh.

---

### AI Summarization Functions

#### `GenerateSummarizations(folder, overwrite = FALSE, max_words = 40, provider = "gemini")`
Generates AI-powered summaries for all notes in a vault folder. Supports:
- **Providers:** Gemini (default) or LM Studio
- **Parameters:** Overwrite existing summaries, maximum word count

#### `GetSummarization(file)`
Returns the path to the summarization file for a given note.

#### `GetSummarizationContent(file)`
Returns the content of a summarization file (or empty string if not found).

---

### AI Topic Recommendation Functions

#### `RecommendNewTopics(folder, num_topics = 3)`
Uses AI to recommend new study topics based on existing notes in a vault folder. Returns topic names only.

---

### Index Generation Functions

#### `GenerateObsidianIndex(folder, include_summarizations = TRUE)`
Creates a wikilink index file for an Obsidian vault folder. Can optionally include summaries as additional content.

---

### PDF Generation Functions

#### `GeneratePDF(folder)`
Converts all markdown notes in a vault folder to PDF files using Pandoc and TinyTeX. Includes:
- Page breaks between notes
- Custom YAML headers with image path support
- XeLaTeX engine for proper Unicode rendering

---

### HTML Conversion Functions

#### `ConvertHTMLtoMarkdown()`
Converts HTML files in the `./html/` folder to Markdown format using Pandoc, saving output to `./markdown/`.

---

### New Note Creation Functions

#### `ExplainAndSaveNewNoteToObsidian(prompt, new_note)`
Generates a new note with AI-generated explanatory content about a given topic and saves it to the Obsidian vault.

---

## Project Structure

```
Obsidian/
├── R/                          # Main scripts
│   ├── SETUP.R                # Environment setup
│   ├── Obsidian.R             # Main orchestration script
│   ├── opencode_describe_image.R
│   ├── opencode_analyze_project.R
│   └── opencode_access_context7.R
├── functions/                 # Reusable functions
│   ├── GetObsidianNotes.R
│   ├── GetObsidianIndex.R
│   ├── GenerateYAMLfrontmatter.R
│   ├── InsertYAMLfrontmatter.R
│   ├── RemoveYAMLfrontmatter.R
│   ├── InsertPrefix.R
│   ├── RemovePrefix.R
│   ├── InsertBlankLine.R
│   ├── GenerateSummarizations.R
│   ├── GetSummarization.R
│   ├── GetSummarizationContent.R
│   ├── RecommendNewTopics.R
│   ├── GenerateObsidianIndex.R
│   ├── GeneratePDF.R
│   ├── ConvertHTMLtoMarkdown.R
│   └── ExplainAndSaveNewNoteToObsidian.R
├── yaml/                      # YAML templates
│   └── template.yaml
├── prompts/                   # AI prompt files
├── images/                    # Images for description
├── html/                      # HTML files to convert
├── markdown/                  # Converted markdown files
├── pdf/                       # Generated PDF files
└── summarizations/            # AI-generated summaries
```

---

## Dependencies

### R Packages
- `minifunctions` - Utility functions and helpers
- `rstudiotools` - RStudio-specific utilities (terminals, media display)
- `aitools` - AI model integration (Gemini, LM Studio)
- `usethis` - Git/GitHub management
- `pak` / `devtools` - Package installation
- `tinytex` - PDF generation support
- `rmarkdown` - Markdown rendering

### External Tools
- **Pandoc** - Markdown to PDF conversion
- **LM Studio** - Local LLM inference
- **Gemini API** - Cloud-based AI model (requires API key)

---

## Usage Examples

### Generate YAML Frontmatter for All Vaults
```r
source("R/Obsidian.R")
for (folder in obsidian_folders) GenerateYAMLfrontmatter(folder)
```

### Generate AI Summaries
```r
# Using Gemini (default)
for (folder in obsidian_folders) GenerateSummarizations(folder, provider = "gemini")

# Using LM Studio
for (folder in obsidian_folders) GenerateSummarizations(folder, provider = "lmstudio")
```

### Create PDF Exports
```r
for (folder in obsidian_folders) GeneratePDF(folder)
```

---

## Workflow

1. **Setup:** Run `SETUP.R` to initialize git and install dependencies
2. **Main Operations:** Run `Obsidian.R` to execute systematic operations
3. **Individual Tasks:** Use specific scripts for targeted operations (image description, project analysis)

---

## Notes

- The project uses a modular design with functions sourced from the `functions/` folder
- YAML templates are stored in `yaml/template.yaml` and customized per vault
- AI summaries are stored in `summarizations/` subfolders
- PDF outputs are saved to the `pdf/` folder
- HTML files are converted to markdown and saved to `markdown/` folder
