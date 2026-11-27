# Batch Print PDFs (PowerShell)

A PowerShell script to silently batch print all PDFs in a folder alphabetically using your default printer.

## Prerequisites
* Windows with a desktop PDF viewer (Adobe Acrobat, Foxit, or Edge) set as the default `.pdf` app.
* Target printer set as the Windows default.

## Setup
```powershell
git clone https://github.com](https://github.com/jay-murage/batch-print-pdfs.git
cd batch-print-pdfs
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

## Usage
Pass your PDF folder path directly when running the script:
```powershell
.\print-pdfs.ps1 -FolderPath "C:\Path\To\Your\PDFs"
```
*(Or edit the default `$FolderPath` inside `print-pdfs.ps1` and run `.\print-pdfs.ps1`.)*

## Notes
* **Out-of-order/skipped files:** Increase `Start-Sleep -Seconds 3` in `print-pdfs.ps1` for large PDFs.
* **Leftover viewer windows:** Close them with `Stop-Process -Name "Acrobat"` (or `"msedge"` / `"FoxitPDFReader"`).

