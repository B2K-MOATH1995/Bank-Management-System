param(
    [string]$Compiler = 'cl.exe'
)

$ErrorActionPreference = 'Stop'
$compilerPath = (Get-Command $Compiler -CommandType Application).Source
$outputFolder = Join-Path $PSScriptRoot 'build'
New-Item -ItemType Directory -Path $outputFolder -Force | Out-Null

Push-Location $PSScriptRoot
try {
    switch ([IO.Path]::GetFileName($compilerPath)) {
        'cl.exe' {
            & $compilerPath /nologo /std:c++17 /EHsc /utf-8 /D_CRT_SECURE_NO_WARNINGS `
                main.cpp `
                /Fobuild/main.obj /Febuild/BankManagementSystem.exe
        }
        'clang++.exe' {
            & $compilerPath -std=c++17 -fms-extensions -static `
                main.cpp `
                -o build/BankManagementSystem.exe
        }
        default {
            throw 'Use cl.exe or clang++.exe with a Windows toolchain.'
        }
    }

    if ($LASTEXITCODE -ne 0) {
        throw "C++ build failed with exit code $LASTEXITCODE."
    }

    foreach ($sampleFile in 'Clients.txt', 'Currencies.txt', 'Users.txt') {
        $runtimeFile = Join-Path $outputFolder $sampleFile
        if (!(Test-Path -LiteralPath $runtimeFile)) {
            Copy-Item -LiteralPath $sampleFile -Destination $runtimeFile
        }
    }
}
finally {
    Pop-Location
}
