# downloads images used by the Destinations page into public/images
# Run this in PowerShell from the project root:
# Set-Location -LiteralPath "C:\path\to\your\project\indian-tourism"; .\scripts\download-images.ps1

$imagesDir = "public\images"
if (-not (Test-Path $imagesDir)) {
    New-Item -ItemType Directory -Path $imagesDir -Force | Out-Null
}

Write-Output "Downloading images to $imagesDir ..."

$files = @(
    @{ Url = 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1600&q=80'; Out = "$imagesDir\kerala.jpg" },
    @{ Url = 'https://images.unsplash.com/photo-1549893076-9aa3f88c1d6c?auto=format&fit=crop&w=1600&q=80'; Out = "$imagesDir\agra.jpg" },
    @{ Url = 'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=1600&q=80'; Out = "$imagesDir\varanasi.jpg" }
)

foreach ($f in $files) {
    try {
        Write-Output "Downloading $($f.Url) -> $($f.Out)"
        Invoke-WebRequest -Uri $f.Url -OutFile $f.Out -UseBasicParsing -ErrorAction Stop
    } catch {
        Write-Error "Failed to download $($f.Url): $_"
    }
}

Write-Output "Done. Refresh the app to see the local images (hot-reload may pick them up automatically)."