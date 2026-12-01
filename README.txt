to install ollama:
irm https://ollama.com/install.ps1 | iex  

to install gemma 4 e2b:
ollama run gemma4:e2b 

for PowerShell running use this:

$env:OLLAMA_ORIGINS="*"

ollama serve

if not working close ollama from system tray and close PowerShell then try again. 


ORBIT — LOCAL OLLAMA ASSISTANT

FILES
- index.html: app layout
- style.css: visual design
- app.js: Ollama connection, chat, attachments and exports
- START-OLLAMA-WITH-CORS.bat: starts Ollama with browser CORS enabled

GET STARTED
1. Extract this folder.
2. If Ollama is already running in the Windows system tray, right-click its icon and choose Quit.
3. Double-click START-OLLAMA-WITH-CORS.bat. Keep its terminal window open.
4. Open index.html in a recent version of Chrome or Edge.
5. Open Settings (gear), click Test connection, and choose gemma4:e2b (or another exact tag shown by `ollama list`).

SUPPORTED ATTACHMENTS
- Images: PNG, JPG, WEBP and other browser-supported image formats. The selected Ollama model must support vision.
- PDF: text extraction (scanned PDFs need OCR, which is not included).
- Word: DOCX
- Spreadsheets: XLSX, XLS
- Text/source: TXT, Markdown, CSV, JSON, XML, HTML, logs, JS, TS, CSS, Python, Java, C/C++, SQL, YAML, TOML, INI and EML.
- 20 MB per file limit in this browser app.

EXPORTS
Assistant answers can be saved as TXT, PDF or PNG. PNG is a picture of the plain text answer, not a newly generated AI illustration.

NOTES
- Ollama generation runs locally. PDF/DOCX/XLSX reading and PDF export libraries load from CDNs, so an internet connection is needed to load those libraries. Plain chat and basic text files do not need those libraries.
- Chat text and settings are saved in this browser's local storage. Attached file contents are not saved after a page reload.
- Delete a conversation with the × button beside it in the Recent Conversations list.
- The app does not include web search or external agent tools.
- If you use a different port or host, change the Ollama server address in Settings.
- Avoid exposing Ollama to untrusted networks. OLLAMA_ORIGINS=* is convenient for local development, but broad; keep Ollama bound to localhost.
