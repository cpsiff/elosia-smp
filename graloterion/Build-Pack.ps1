$ErrorActionPreference='Stop'
$index=Get-Content "$PSScriptRoot/modrinth.index.json" -Raw | ConvertFrom-Json
$pack="$PSScriptRoot/Graloterion-$($index.versionId).mrpack"
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive=[IO.Compression.ZipFile]::Open($pack,'Create')
try {
 foreach($path in 'modrinth.index.json','overrides/options.txt'){
 [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,"$PSScriptRoot/$path",$path)
 }
} finally {$archive.Dispose()}

