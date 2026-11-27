# ssh array
function germany {
 ssh root@144.31.180.211
}
function pihole {
 ssh pfapostol@pi.hole
}

# goto array
function slcode {
 param([string]$subdir)

 if ($subdir) {
 Set-Location (Join-Path "H:\code" $subdir)
 } else {
 Set-Location "H:\code"
 }
}
function work {
 param([string]$subdir)

 if ($subdir) {
 Set-Location (Join-Path "W:\" $subdir)
 } else {
 Set-Location "W:\"
 }
}

Register-ArgumentCompleter -CommandName slcode -ParameterName subdir -ScriptBlock {
    param($commandName, $parameterName, $wordToComplete)
    $base = "H:\code"
    Get-ChildItem -Path "$base\$wordToComplete*" -Directory -ErrorAction SilentlyContinue |
        ForEach-Object {
            $_.Name
        }
}

Register-ArgumentCompleter -CommandName work -ParameterName subdir -ScriptBlock {
    param($commandName, $parameterName, $wordToComplete)
    $base = "W:\"
    Get-ChildItem -Path "$base\$wordToComplete*" -Directory -ErrorAction SilentlyContinue |
        ForEach-Object {
            $_.Name
        }
}

function apktool { java -jar "C:\Users\pfapostol\Desktop\AndroidReverse\tools\apktool_3.0.2.jar" @args }


[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
chcp 65001 | Out-Null