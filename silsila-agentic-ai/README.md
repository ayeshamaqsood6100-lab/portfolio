# Silsila: Agentic AI Sales Follow-up Assistant

Generative and Agentic AI for Business, IBA Karachi, December 2026 (group project)

Silsila reads a business development inbox, works out where each conversation stands and who acts next, and saves a ready reply as a Gmail draft. A Google Sheets tracker ranks every conversation by urgency. A person reviews every draft and nothing is sent automatically

## Results on 21 test conversations
| Measure | Result |
|---|---|
| Who acts next identified correctly | 100% (21 of 21) |
| Deal stage identified correctly | 76% (16 of 21) |
| Drafts usable with only small edits | 67% (12 of 18) |
| Estimated time saved per person | about 3 hours a week |

## How it works
- Three AI agents (Classifier, Analyst, Writer) with a self-check step that confirms every quote exists in the email
- Retrieval from a company facts table so drafts use only checked facts
- Built in n8n with Gmail, Google Sheets and Groq models

## Files
- `Silsila_Project_Report.pdf`: full report with method, results and business impact
- `Silsila_Presentation.pdf`: final presentation
- `Roshni_Solar_Case_Study.pdf`: the fictional company used for testing
- `Silsila_Knowledge_Base.pdf`: company facts and tone guide used by the agent
- `workflow/`: n8n workflow files with credentials removed (add your own Gmail, Sheets and Groq credentials and Sheet ID to run)
