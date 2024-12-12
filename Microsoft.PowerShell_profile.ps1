#oh-my-posh init pwsh --config $env:POSH_THEMES_PATH/rudolfs-light.omp.json | Invoke-Expression
oh-my-posh init pwsh --config $env:POSH_THEMES_PATH/pure.omp.json | Invoke-Expression

# cd aliases
Function Set-AthenaTestsLocation { Set-Location -Path ~\src\os\src\sdktools\srvperf\PerfBAGs\Tests }
Function Set-SrcLocation { Set-Location -Path ~\src }
Function Set-DotfilesLocation { Set-Location -Path ~\dotfiles }

Set-Alias -Name DF -Value Set-DotfilesLocation
Set-Alias -Name S  -Value Set-SrcLocation
Set-Alias -Name AT -Value Set-AthenaTestsLocation

# git aliases
Function Invoke-GitStatus { git status }
Function Invoke-GitLog { git log }
Function Invoke-GitAdd {
    Param (
        [Parameter(Position = 0)]
        [string]
        $file0,
        [Parameter(Position = 1)]
        [string]
        $file1,
        [Parameter(Position = 2)]
        [string]
        $file2,
        [Parameter(Position = 3)]
        [string]
        $file3,
        [Parameter(Position = 4)]
        [string]
        $file4,
        [Parameter(Position = 5)]
        [string]
        $file5,
        [Parameter(Position = 6)]
        [string]
        $file6,
        [Parameter(Position = 7)]
        [string]
        $file7,
        [Parameter(Position = 8)]
        [string]
        $file8,
        [Parameter(Position = 9)]
        [string]
        $file9
    )
    git add $file0 $file1 $file2 $file3 $file4 $file5 $file6 $file7 $file8 $file9
}
Function Invoke-GitAddAll { git add --all }
Function Invoke-GitBranch { git branch }
Function Invoke-GitBranchVerbose { git branch -vv }
Function Invoke-GitBranchRemote { git branch -r }
Function Invoke-GitBranchDelete {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git branch -d $branch
}
Function Invoke-GitBranchDeleteForce {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git branch -D $branch
}
Function Invoke-GitCommitMessage {
    Param (
        [Parameter(Position = 0)]
        [string]
        $msg
    )
    git commit -m $msg
}
Function Invoke-GitCommitAll { git commit -a }
Function Invoke-GitCommitAllAmendNoEdit { git commit -a --amend --no-edit }
Function Invoke-GitCommitAllMessage {
    Param (
        [Parameter(Position = 0)]
        [string]
        $msg
    )
    git commit -a -m $msg
}
Function Invoke-GitCheckout {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git checkout $branch
}
Function Invoke-GitCheckoutNewBranch {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch,
        [Parameter(Position = 1)]
        [string]
        $fromBranch
    )
    git checkout -b $branch $fromBranch
}
Function Invoke-GitCherryPick {
    Param (
        [Parameter(Position = 0)]
        [string]
        $hash0,
        [Parameter(Position = 1)]
        [string]
        $hash1,
        [Parameter(Position = 2)]
        [string]
        $hash2,
        [Parameter(Position = 3)]
        [string]
        $hash3,
        [Parameter(Position = 4)]
        [string]
        $hash4,
        [Parameter(Position = 5)]
        [string]
        $hash5,
        [Parameter(Position = 6)]
        [string]
        $hash6,
        [Parameter(Position = 7)]
        [string]
        $hash7,
        [Parameter(Position = 8)]
        [string]
        $hash8,
        [Parameter(Position = 9)]
        [string]
        $hash9
    )
    git cherry-pick $hash0 $hash1 $hash2 $hash3 $hash4 $hash5 $hash6 $hash7 $hash8 $hash9
}
Function Invoke-GitDiff {
    Param (
        [Parameter(Position = 0)]
        [string]
        $hashA,
        [Parameter(Position = 1)]
        [string]
        $hashB
    )
    git diff $hashA $hashB
}
Function Invoke-GitDiffCached { git diff --cached }
Function Invoke-GitFetch {
    Param (
        [Parameter(Position = 0)]
        [string]
        $remote
    )
    git fetch $remote
}
Function Invoke-GitFetchOrigin { git fetch origin }
Function Invoke-GitPull { git pull }
Function Invoke-GitPush {
    Param (
        [Parameter(Position = 0)]
        [string]
        $remote,
        [Parameter(Position = 1)]
        [string]
        $branch
    )
    git push $remote $branch
}
Function Invoke-GitPushForce {
    Param (
        [Parameter(Position = 0)]
        [string]
        $remote,
        [Parameter(Position = 1)]
        [string]
        $branch
    )
    git push -f $remote $branch
}
Function Invoke-GitRemote { git remote }
Function Invoke-GitRemoteVerbose { git remote -vv }
Function Invoke-GitRebase {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git rebase $branch
}
Function Invoke-GitRebaseInteractive {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git rebase -i $branch
}
Function Invoke-GitRebaseAbort { git rebase --abort }
Function Invoke-GitRebaseContinue { git rebase --continue }
Function Invoke-GitShow {
    Param (
        [Parameter(Position = 0)]
        [string]
        $hash
    )
    git show $hash
}
Function Invoke-GitStash { git stash }
Function Invoke-GitStashPop { git stash pop }
Function Invoke-GitStashDrop { git stash drop }
Function Invoke-GitStashList { git stash list }
Function Invoke-GitWorktreeAdd {
    Param (
        [Parameter(Position = 0)]
        [string]
        $path,
        [Parameter(Position = 1)]
        [string]
        $branch,
        [Parameter(Position = 2)]
        [string]
        $fromBranch
    )
    git worktree add $path -b $branch $fromBranch
}
Function Invoke-GitWorktreeList { git worktree list }
Function Invoke-GitWorktreePrune { git worktree prune }

Set-Alias -Name gst    -Value Invoke-GitStatus
Set-Alias -Name glg    -Value Invoke-GitLog
Set-Alias -Name ga     -Value Invoke-GitAdd
Set-Alias -Name gaa    -Value Invoke-GitAddAll
Set-Alias -Name gb     -Value Invoke-GitBranch
Set-Alias -Name gbvv   -Value Invoke-GitBranchVerbose
Set-Alias -Name gbr    -Value Invoke-GitBranchRemote
Set-Alias -Name gbd    -Value Invoke-GitBranchDelete
Set-Alias -Name gbD    -Value Invoke-GitBranchDeleteForce
Set-Alias -Name gcmsg  -Value Invoke-GitCommitMessage
Set-Alias -Name gca    -Value Invoke-GitCommitAll
Set-Alias -Name gca!   -Value Invoke-GitCommitAllAmendNoEdit
Set-Alias -Name gcamsg -Value Invoke-GitCommitAllMessage
Set-Alias -Name gco    -Value Invoke-GitCheckout
Set-Alias -Name gcb    -Value Invoke-GitCheckoutNewBranch
Set-Alias -Name gcp    -Value Invoke-GitCherryPick
Set-Alias -Name gd     -Value Invoke-GitDiff
Set-Alias -Name gdca   -Value Invoke-GitDiffCached
Set-Alias -Name gf     -Value Invoke-GitFetch
Set-Alias -Name gfo    -Value Invoke-GitFetchOrigin
Set-Alias -Name gpull  -Value Invoke-GitPull
Set-Alias -Name gpush  -Value Invoke-GitPush
Set-Alias -Name gpushf -Value Invoke-GitPushForce
Set-Alias -Name gr     -Value Invoke-GitRemote
Set-Alias -Name grvv   -Value Invoke-GitRemoteVerbose
Set-Alias -Name grb    -Value Invoke-GitRebase
Set-Alias -Name grbi   -Value Invoke-GitRebaseInteractive
Set-Alias -Name grba   -Value Invoke-GitRebaseAbort
Set-Alias -Name grbc   -Value Invoke-GitRebaseContinue
Set-Alias -Name gsh    -Value Invoke-GitShow
Set-Alias -Name gsta   -Value Invoke-GitStash
Set-Alias -Name gstp   -Value Invoke-GitStashPop
Set-Alias -Name gstd   -Value Invoke-GitStashDrop
Set-Alias -Name gstl   -Value Invoke-GitStashList
Set-Alias -Name gwta   -Value Invoke-GitWorktreeAdd
Set-Alias -Name gwtl   -Value Invoke-GitWorktreeList
Set-Alias -Name gwtp   -Value Invoke-GitWorktreePrune

Function Initialize-TReX {
    Import-Module \\sesdfs\1Windows\TestContent\CORE\FUN\SrvPerf\Tools\TReXCLI\TReX-CLI.psd1
    Import-Module \\sesdfs\1Windows\TestContent\CORE\FUN\SrvPerf\Tools\TestPassStatus\Latest\TestPassStatus.psd1
}

Set-Alias -Name intrex -Value Initialize-TReX

Function Find-File {
    Param (
        [Parameter(Position = 0)]
        [string]
        $path,
        [Parameter(Position = 1)]
        [string]
        $filePattern
    )
    where.exe /T /R $path $filePattern
}

Set-Alias -Name ff -Value Find-File
