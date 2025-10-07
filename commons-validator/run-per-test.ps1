<#
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

  http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
#>
# run-per-test.ps1  — generate per-test spectra files under target\spectra
$ErrorActionPreference = "Stop"

# Location of java.exe (defaults to PATH)
$java = ${env:JAVA_CMD}
if (-not $java) { $java = 'java' }

# Fetch the JUnit console launcher if needed
$consoleVersion = '1.11.3'
$consoleName = "junit-platform-console-standalone-$consoleVersion.jar"
$consoleDir = Join-Path -LiteralPath $PSScriptRoot -ChildPath 'target\tools'
$consoleJar = Join-Path -LiteralPath $consoleDir -ChildPath $consoleName
if (-not (Test-Path $consoleJar)) {
  Write-Host "Downloading $consoleName ..."
  New-Item -ItemType Directory -Force -Path $consoleDir | Out-Null
  $url = "https://repo.maven.apache.org/maven2/org/junit/platform/junit-platform-console-standalone/$consoleVersion/$consoleName"
  Invoke-WebRequest -Uri $url -OutFile $consoleJar
}

# 2) Test class and the specific test methods you want to run:
$testClass  = 'org.apache.commons.validator.routines.UrlValidatorTest'
$methodNames = @(
  'testIsValid',
  'testValidator276'
  # add more test method names here if you want them run individually
)

# Keep artifacts under target so RAT doesn't complain
New-Item -ItemType Directory -Force -Path 'target\spectra' | Out-Null

$i = 1
foreach ($m in $methodNames) {
  Write-Host "=== Running T$($i): $testClass#$m ==="

  # Clean previous coverage log
  Remove-Item -Force -ErrorAction SilentlyContinue 'target\method-coverage.log'

  # Run just this test method using the console launcher
  $classPath = "$(Join-Path $PSScriptRoot 'target\test-classes');$(Join-Path $PSScriptRoot 'target\classes')"
  & $java -jar $consoleJar --class-path $classPath --select-method "$testClass#$m" | Out-Host

  $pass = $LASTEXITCODE -eq 0
  if ($pass) { $status = 'PASS' } else { $status = 'FAIL' }

  # Create per-test spectrum file
  $outfile = "target\spectra\T$($i).txt"
  if (Test-Path 'target\method-coverage.log') {
    Copy-Item 'target\method-coverage.log' $outfile -Force
  } else {
    # No methods hit? create an empty file so we still record status
    '' | Out-File $outfile -Encoding ascii
  }
  Add-Content -Path $outfile -Value $status

  Write-Host "Saved $outfile [$status]"
  $i++
}
