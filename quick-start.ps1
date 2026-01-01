# Quick Start Script for Zomato Review ETL POC (Windows PowerShell)

Write-Host "🚀 Starting Zomato Review ETL and Enrichment POC" -ForegroundColor Green
Write-Host "=================================================" -ForegroundColor Green

# Check prerequisites
$pythonAvailable = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonAvailable) {
    Write-Host "❌ Python is not installed. Please install Python 3.7+ first." -ForegroundColor Red
    exit 1
}

$javaAvailable = Get-Command java -ErrorAction SilentlyContinue
if (-not $javaAvailable) {
    Write-Host "❌ Java is not installed. Please install Java 21+ first." -ForegroundColor Red
    exit 1
}

$mavenAvailable = Get-Command mvn -ErrorAction SilentlyContinue
if (-not $mavenAvailable) {
    Write-Host "❌ Maven is not installed. Please install Maven 3.6+ first." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Prerequisites check passed" -ForegroundColor Green

# Install Python dependencies
Write-Host "📦 Installing Python dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install Python dependencies" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Python dependencies installed" -ForegroundColor Green

# Run Python ETL
Write-Host "🔄 Running Python ETL pipeline..." -ForegroundColor Yellow
python src/main.py

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Python ETL failed" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Python ETL completed" -ForegroundColor Green

# Build Java application
Write-Host "🔨 Building Java application..." -ForegroundColor Yellow
Set-Location zomato-review-enrichment
mvn clean package -DskipTests

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Java build failed" -ForegroundColor Red
    Set-Location ..
    exit 1
}

Write-Host "✅ Java application built" -ForegroundColor Green

# Start Java application
Write-Host "🚀 Starting Java enrichment service..." -ForegroundColor Yellow
$javaProcess = Start-Process -FilePath java -ArgumentList "-jar target\zomato-review-enrichment-0.0.1-SNAPSHOT.jar" -NoNewWindow -PassThru

# Wait for service to start
Write-Host "⏳ Waiting for service to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Test the API
Write-Host "🧪 Testing API endpoints..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri http://localhost:8080/api/reviews/sentiment-stats -Method GET -TimeoutSec 10
    Write-Host "✅ API is responding" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Sentiment Statistics:" -ForegroundColor Cyan
    Write-Host $response.Content -ForegroundColor White
    Write-Host ""
    Write-Host "🎉 POC is running successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Available endpoints:" -ForegroundColor Cyan
    Write-Host "  - http://localhost:8080/api/reviews/enriched" -ForegroundColor White
    Write-Host "  - http://localhost:8080/api/reviews/sentiment-stats" -ForegroundColor White
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the service" -ForegroundColor Yellow

    # Wait for user to stop
    try {
        [Console]::TreatControlCAsInput = $true
        while ($true) {
            if ([Console]::KeyAvailable) {
                $key = [Console]::ReadKey($true)
                if ($key.Key -eq 'C' -and $key.Modifiers -band [ConsoleModifiers]::Control) {
                    break
                }
            }
            Start-Sleep -Milliseconds 100
        }
    }
    finally {
        [Console]::TreatControlCAsInput = $false
    }
}
catch {
    Write-Host "❌ API is not responding: $($_.Exception.Message)" -ForegroundColor Red
    Stop-Process -Id $javaProcess.Id -Force -ErrorAction SilentlyContinue
    Set-Location ..
    exit 1
}
finally {
    # Cleanup
    Stop-Process -Id $javaProcess.Id -Force -ErrorAction SilentlyContinue
    Set-Location ..
}