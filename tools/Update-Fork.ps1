# PowerShell 7. Default checks only. -Prepare creates a local test branch.
param([switch]$Prepare)
$ErrorActionPreference = 'Stop'
function Invoke-RepoGit {
    $result = & git -C "$PSScriptRoot/.." @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed: $args $result" }
    $result
}
if ((Invoke-RepoGit remote get-url upstream) -ne 'https://github.com/amitskr/RustTube.git') {
    throw 'Check upstream remote before syncing.'
}
$tag = (Invoke-RestMethod 'https://api.github.com/repos/amitskr/RustTube/releases/latest').tag_name
if ($tag -notmatch '^v\d+\.\d+\.\d+$') { throw "Review unexpected release tag $tag" }
Invoke-RepoGit fetch upstream "refs/tags/$tag"
$release = Invoke-RepoGit rev-parse 'FETCH_HEAD^{commit}'
$base = 'codex/joe'
$count = Invoke-RepoGit rev-list --count "$base..$release"
"Latest stable $tag ($release), $count new commits"
if ($count -eq 0) { return }
$tree = Invoke-RepoGit merge-tree --write-tree $base $release
$source = Invoke-RepoGit show ($tree + ':src/updater.rs')
if ($source -notcontains 'const REPO: &str = "jojomojo249/RustTube";') { throw 'Review updater before merging.' }
'Merge preview passed. Run with -Prepare to stage for testing.'
if (!$Prepare) { return }
if ((Invoke-RepoGit status --porcelain) -or (Invoke-RepoGit branch --show-current) -ne $base) {
    throw 'Start on a clean codex/joe checkout.'
}
Invoke-RepoGit switch -c "codex/test-$tag" $base
Invoke-RepoGit merge --no-ff -m "Test upstream $tag" $release
'Run the Windows build, tests and playback checks before merging into codex/joe.'
