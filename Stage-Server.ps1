# PowerShell 7. Create a fresh staging directory. Does not start Java or agree to terms.
param([Parameter(Mandatory)][string]$Destination)
$ErrorActionPreference='Stop'
if(Test-Path -LiteralPath $Destination){throw 'Choose a new staging folder'}
$dir=(New-Item -ItemType Directory -Path $Destination).FullName
New-Item -ItemType Directory -Path "$dir/mods" | Out-Null
$pack=Get-Content -Raw "$PSScriptRoot/modrinth.index.json" | ConvertFrom-Json
foreach($f in $pack.files){
 if($f.env.server -ne 'required'){continue}
 if($f.path -notmatch '^mods/[a-zA-Z0-9_+.-]+\.jar$'){throw 'Unexpected mod path'}
 $target=Join-Path $dir $f.path
 Invoke-WebRequest $f.downloads[0] -OutFile $target
 if((Get-FileHash $target -Algorithm SHA512).Hash -ne $f.hashes.sha512){throw "Invalid download $target"}
}
$mc=$pack.dependencies.minecraft
$loader=$pack.dependencies.'fabric-loader'
Invoke-WebRequest "https://meta.fabricmc.net/v2/versions/loader/$mc/$loader/2.0.1/server/jar" -OutFile "$dir/fabric.jar"
$zip=[IO.Compression.ZipFile]::OpenRead("$dir/fabric.jar")
try{if(!$zip.GetEntry('META-INF/MANIFEST.MF')){throw 'Invalid Fabric launcher'}}finally{$zip.Dispose()}
Copy-Item "$PSScriptRoot/server.properties.example" "$dir/server.properties"
Get-FileHash "$dir/fabric.jar" | Select-Object Hash
