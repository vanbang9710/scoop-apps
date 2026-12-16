#1 Autoupdate workflow https://github.com/ScoopInstaller/Scoop/wiki/App-Manifest-Autoupdate
$checkver = "$env:SCOOP/apps/scoop/current/bin/checkver.ps1"
$dir = 'E:\GitApps\scoop-apps\bucket'
& $checkver -Dir $dir WindowTabs
& $checkver -Dir $dir WindowTabs -ForceUpdate
scoop install "$dir\WindowTabs.json"
gsudo scoop install "$dir\WindowTabs.json"
scoop uninstall WindowTabs
gsudo scoop uninstall WindowTabs
scoop update WindowTabs -f
# git push
scoop update

& $checkver -Dir $dir *
& $checkver -Dir $dir * -Update
& $checkver -Dir $dir * -ForceUpdate
& $checkver -Dir $dir * -SkipUpdated
& $checkver -Dir $dir WindowTabs -Version 2025.06.30
& $checkver -Dir $dir WindowTabs -Update -Version 2025.06.30
& $checkver -Dir $dir WindowTabs -Update -Version 642build32
scoop status
