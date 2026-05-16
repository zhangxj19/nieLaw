# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Legal document generation workspace for bankruptcy-related litigation. Python scripts generate formatted `.docx` court filings (答辩状, 质证意见, etc.) using `python-docx`, with reference templates and source materials stored in `data/`.

## Structure

- `inputs/` — Source materials: plaintiff complaints, evidence lists, reference templates (`.docx`/`.pdf`). Gitignored.
- `outputs/` — Generated court filings. Gitignored.
- `data/` — Legal reference texts (e.g. `民法典.txt`). Tracked in git.
- `generate_*.py` — Scripts that produce `.docx` court documents. Each script is self-contained and writes output to `outputs/`.

## Key Commands

```bash
# Generate a document (each script is standalone)
python3 generate_defense.py
python3 generate_evidence_opinion.py
```

## Feedback and Instruction Updates

- When the user corrects you or gives you a new process requirement, actively assess whether the correction or requirement should be summarized into this `CLAUDE.md` file so the same mistake is less likely to happen in future sessions.
- If the correction reflects a reusable project preference, workflow rule, formatting rule, citation rule, or recurring quality issue, update `CLAUDE.md` unless the user clearly intends the instruction to apply only to the current task.
- When making such an update, keep it concise and place it in the most relevant section rather than duplicating the full conversation.

## Document Generation Conventions

- **Formatting reference**: Always analyze existing `.docx` templates in `data/` (paragraph alignment, font sizes, indentation, line spacing) before generating new documents. Use `python-docx` to inspect `Document.paragraphs[].paragraph_format` and `runs[].font` properties.
- **Font**: Body text uses `Times New Roman` 12pt (152400 EMU). Titles use 16-18pt. Set East Asian font via `rPr.rFonts.set(qn('w:eastAsia'), font_name)`.
- **Page layout**: A4-like (7560310 x 10692130 EMU), margins ~2.54cm, 1.5x line spacing.
- **Bold runs**: Party names in headings, argument point headings (一、二、三…), signature block labels.
- **First-line indent**: Body paragraphs use `Emu(304800)` (~2.4cm); argument headings use `Emu(306070)`.
- **Signature block**: Right-aligned via `first_line_indent=Emu(2294890)` (答辩状) or `left_indent=Emu(2272030)` (质证意见).

## Legal Citation Rules

- **Never fabricate legal provisions.** When citing a law article, first search for the full text locally in `data/` (e.g. `data/民法典.txt`). If the text is not available locally, search the web for the authoritative source, then save it to `data/` for future use. Only quote text that has been verified against a local copy.
- PRC Civil Code (民法典): Art. 701 = guarantor's right to assert debtor's defenses; Art. 702 = set-off/rescission rights; Art. 766 = recourse factoring limits.
- Enterprise Bankruptcy Law (企业破产法) Art. 46: interest stops accruing upon acceptance of bankruptcy application.

## File Naming Convention

Output files follow: `{date}-{party}-{court}-{opponent}{case_type}-{doc_type}.docx`
Example: `20250915-上海蚕丛-静安法院-南京银行上海分行保理合同纠纷-民事答辩状.docx`
