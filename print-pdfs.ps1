param(
    [string]$FolderPath = "C:\Path\To\Your\PDFs"
)

Get-ChildItem -Path $FolderPath -Filter *.pdf | Sort-Object Name | ForEach-Object {
    Start-Process -FilePath $_.FullName -Verb Print -WindowStyle Hidden
    Start-Sleep -Seconds 3
}
