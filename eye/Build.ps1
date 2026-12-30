param([string]$Server,[string]$Java,[string]$Compiler)
$ErrorActionPreference='Stop'
$classes=New-Item -ItemType Directory (Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString()))
$cp=@((Get-ChildItem "$Server/.fabric/remappedJars" -Recurse -Filter server-intermediary.jar).FullName)
$cp+=(Get-ChildItem "$Server/libraries" -Recurse -Filter *.jar).FullName
& $Java -jar $Compiler -21 -proc:none -classpath ($cp -join [IO.Path]::PathSeparator) -d $classes.FullName "$PSScriptRoot/Locator.java" "$PSScriptRoot/Portals.java"
if($LASTEXITCODE){throw 'Compile failed'}
Copy-Item "$PSScriptRoot/*.json" $classes.FullName
[IO.Compression.ZipFile]::CreateFromDirectory($classes.FullName,(Join-Path (Resolve-Path "$Server/mods").Path 'elosia-eyes.jar'))
