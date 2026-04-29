Start-Process dotnet-script -ArgumentList ".template.scripts/GenerateAssembly.csx" -NoNewWindow -Wait -RedirectStandardOutput ".template.scripts/script_output.txt" -RedirectStandardError ".template.scripts/script_error.txt"
if ($LASTEXITCODE -ne 0) {
    $errorContent = Get-Content ".template.scripts/script_error.txt" -Raw -ErrorAction SilentlyContinue
    Write-Error "GenerateAssembly.csx failed (exit code $LASTEXITCODE). Ensure the plugin project is built (dotnet publish) and signed. Error: $errorContent"
    exit 1
}