# Test script to verify external URLs
$urls = @(
    "https://cdn.tailwindcss.com",
    "https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css",
    "https://fonts.googleapis.com/css2?family=Itim&display=swap"
)

foreach ($url in $urls) {
    try {
        $response = Invoke-WebRequest -Uri $url -Method HEAD -ErrorAction Stop
        Write-Host "✓ $url - Status: $($response.StatusCode)"
    } catch {
        Write-Host "✗ $url - Error: $($_.Exception.Message)"
    }
}
