param (
    [switch]$Build,
    [switch]$Test,
    [switch]$Run,
    [switch]$SetupDB,
    [switch]$Help
)

$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition

if ($Help -or (-not $Build -and -not $Test -and -not $Run -and -not $SetupDB)) {
    Write-Host "Usage: .\run.ps1 [-Build] [-Test] [-Run] [-SetupDB] [-Help]"
    Write-Host "Options:"
    Write-Host "  -Build      Compiles the Java source files and packages the JAR."
    Write-Host "  -Test       Runs JUnit 5 unit tests."
    Write-Host "  -Run        Runs the interactive console application."
    Write-Host "  -SetupDB    Initializes the MySQL database using schema.sql."
    Write-Host "  -Help       Displays this help message."
    exit
}

# 1. Resolve local Maven setup
$mavenRoot = Join-Path $PSScriptRoot ".maven"
$mvnCmd = ""

if (Test-Path (Join-Path $mavenRoot "apache-maven-3.9.16\bin\mvn.cmd")) {
    $mvnCmd = Join-Path $mavenRoot "apache-maven-3.9.16\bin\mvn.cmd"
} else {
    Write-Host "Local Apache Maven not found. Downloading Apache Maven 3.9.16..." -ForegroundColor Cyan
    $mavenZip = Join-Path $PSScriptRoot "maven.zip"
    $mavenUrl = "https://archive.apache.org/dist/maven/maven-3/3.9.16/binaries/apache-maven-3.9.16-bin.zip"
    
    try {
        # Use TLS 1.2
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip -UseBasicParsing
        
        Write-Host "Extracting Apache Maven..." -ForegroundColor Cyan
        Expand-Archive -Path $mavenZip -DestinationPath $mavenRoot
        Remove-Item $mavenZip
        
        $mvnCmd = Join-Path $mavenRoot "apache-maven-3.9.16\bin\mvn.cmd"
        Write-Host "Maven set up completed at: $mvnCmd" -ForegroundColor Green
    } catch {
        Write-Error "Failed to download/extract Maven: $_"
        exit 1
    }
}

# 2. Handle DB Initialization
if ($SetupDB) {
    Write-Host "Reading database credentials from config.properties..." -ForegroundColor Cyan
    $configPath = Join-Path $PSScriptRoot "src\main\resources\config.properties"
    $dbUser = "root"
    $dbPass = ""
    
    if (Test-Path $configPath) {
        $configLines = Get-Content $configPath
        foreach ($line in $configLines) {
            $line = $line.Trim()
            if ($line.StartsWith("#") -or $line -eq "") { continue }
            $parts = $line -split '=', 2
            if ($parts.Length -eq 2) {
                $key = $parts[0].Trim()
                $val = $parts[1].Trim()
                if ($key -eq "db.username") { $dbUser = $val }
                if ($key -eq "db.password") { $dbPass = $val }
            }
        }
    } else {
        Write-Host "config.properties not found. Using default root user with no password." -ForegroundColor Yellow
    }

    Write-Host "Running schema.sql against MySQL server..." -ForegroundColor Cyan
    
    # Check if mysql.exe is available in system PATH or standard MySQL installer directory
    $mysqlPath = "mysql"
    if (-not (Get-Command "mysql" -ErrorAction SilentlyContinue)) {
        # Try standard install path on Windows
        $stdPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
        if (Test-Path $stdPath) {
            $mysqlPath = "`"$stdPath`""
        } else {
            Write-Error "mysql command line client not found in PATH or at default installer path. Please run schema.sql manually on your MySQL Server."
            exit 1
        }
    }

    $schemaFile = Join-Path $PSScriptRoot "schema.sql"
    
    if ($dbPass -ne "") {
        # Note: -p password (no space)
        # Using CMD start to avoid parsing errors
        $cmdString = "$mysqlPath -u $dbUser -p`"$dbPass`" < `"$schemaFile`""
        Invoke-Expression $cmdString
    } else {
        $cmdString = "$mysqlPath -u $dbUser < `"$schemaFile`""
        Invoke-Expression $cmdString
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Database 'srms_db' initialized successfully!" -ForegroundColor Green
    } else {
        Write-Error "Failed to initialize database. MySQL process exited with code $LASTEXITCODE."
    }
}

# 3. Handle Build Action
if ($Build) {
    Write-Host "Building project with Maven..." -ForegroundColor Cyan
    & $mvnCmd clean package
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Maven build failed."
        exit 1
    }
    Write-Host "Maven build completed successfully." -ForegroundColor Green
}

# 4. Handle Test Action
if ($Test) {
    Write-Host "Running JUnit tests with Maven..." -ForegroundColor Cyan
    & $mvnCmd test
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Unit tests failed."
        exit 1
    }
    Write-Host "All tests passed successfully." -ForegroundColor Green
}

# 5. Handle Run Action
if ($Run) {
    Write-Host "Launching Student Result Management System..." -ForegroundColor Cyan
    & $mvnCmd exec:java
}
