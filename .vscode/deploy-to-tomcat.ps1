$ErrorActionPreference = "Stop"

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$tomcatHome = "D:\Tomcat\apache-tomcat-9.0.100"
$webappName = "UnknownSpring"
$targetWebapp = Join-Path $tomcatHome "webapps\$webappName"
$sourceWebapp = Join-Path $projectRoot "src\main\webapp"
$javaSource = Join-Path $projectRoot "src\main\java"
$targetClasses = Join-Path $targetWebapp "WEB-INF\classes"

if (-not (Test-Path $tomcatHome)) {
  throw "Tomcat not found: $tomcatHome"
}

if (Test-Path $targetWebapp) {
  Remove-Item -LiteralPath $targetWebapp -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $targetWebapp | Out-Null
Copy-Item -Path (Join-Path $sourceWebapp "*") -Destination $targetWebapp -Recurse -Force

New-Item -ItemType Directory -Force -Path $targetClasses | Out-Null

$sources = Get-ChildItem -Path $javaSource -Recurse -Filter *.java | ForEach-Object { $_.FullName }
if ($sources.Count -gt 0) {
  $classpath = "$tomcatHome\lib\*;$targetWebapp\WEB-INF\lib\*"
  & javac -encoding UTF-8 -cp $classpath -d $targetClasses $sources
  if ($LASTEXITCODE -ne 0) {
    throw "javac failed with exit code $LASTEXITCODE"
  }
}

Write-Host "Deployed to $targetWebapp"
Write-Host "Open http://localhost:8081/$webappName/"
