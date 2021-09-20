Import-Module posh-git
Import-Module oh-my-posh

# cd aliases
Function Cd-Athena-Tests { Set-Location -Path C:\Users\anpegush\src\os\src\sdktools\srvperf\PerfBAGs\Tests }
Function Cd-Src { Set-Location -Path C:\Users\anpegush\src }
Function Cd-Dotfiles { Set-Location -Path C:\Users\anpegush\dotfiles }

Set-Alias -Name DF -Value Cd-Dotfiles
Set-Alias -Name S  -Value Cd-Src
Set-Alias -Name AT -Value Cd-Athena-Tests

# git aliases
Function Git-Status { git status }
Function Git-Log { git log }
Function Git-Add {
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
Function Git-Add-All { git add --all }
Function Git-Branch { git branch }
Function Git-Branch-Verbose { git branch -vv }
Function Git-Branch-Remote { git branch -r }
Function Git-Branch-Delete {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git branch -d $branch
}
Function Git-Branch-Delete-Force {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git branch -D $branch
}
Function Git-Commit-Message {
    Param (
        [Parameter(Position = 0)]
        [string]
        $msg
    )
    git commit -m $msg
}
Function Git-Commit-All { git commit -a }
Function Git-Commit-All-Amend-No-Edit { git commit -a --amend --no-edit }
Function Git-Commit-All-Message {
    Param (
        [Parameter(Position = 0)]
        [string]
        $msg
    )
    git commit -a -m $msg
}
Function Git-Checkout {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git checkout $branch
}
Function Git-Checkout-New-Branch {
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
Function Git-Cherry-Pick {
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
Function Git-Diff {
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
Function Git-Diff-Cached { git diff --cached }
Function Git-Fetch {
    Param (
        [Parameter(Position = 0)]
        [string]
        $remote
    )
    git fetch $remote
}
Function Git-Fetch-Origin { git fetch origin }
Function Git-Pull { git pull }
Function Git-Push {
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
Function Git-Push-Force {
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
Function Git-Remote { git remote }
Function Git-Remote-Verbose { git remote -vv }
Function Git-Rebase {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git rebase $branch
}
Function Git-Rebase-Interactive {
    Param (
        [Parameter(Position = 0)]
        [string]
        $branch
    )
    git rebase -i $branch
}
Function Git-Rebase-Abort { git rebase --abort }
Function Git-Rebase-Continue { git rebase --continue }
Function Git-Show {
    Param (
        [Parameter(Position = 0)]
        [string]
        $hash
    )
    git show $hash
}
Function Git-Stash { git stash }
Function Git-Stash-Pop { git stash pop }
Function Git-Stash-Drop { git stash drop }
Function Git-Stash-List { git stash list }
Function Git-Worktree-Add {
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
Function Git-Worktree-List { git worktree list }
Function Git-Worktree-Prune { git worktree prune }

Set-Alias -Name gst    -Value Git-Status
Set-Alias -Name glg    -Value Git-Log
Set-Alias -Name ga     -Value Git-Add
Set-Alias -Name gaa    -Value Git-Add-All
Set-Alias -Name gb     -Value Git-Branch
Set-Alias -Name gbvv   -Value Git-Branch-Verbose
Set-Alias -Name gbr    -Value Git-Branch-Remote
Set-Alias -Name gbd    -Value Git-Branch-Delete
Set-Alias -Name gbD    -Value Git-Branch-Delete-Force
Set-Alias -Name gcmsg  -Value Git-Commit-Message
Set-Alias -Name gca    -Value Git-Commit-All
Set-Alias -Name gca!   -Value Git-Commit-All-Amend-No-Edit
Set-Alias -Name gcamsg -Value Git-Commit-All-Message
Set-Alias -Name gco    -Value Git-Checkout
Set-Alias -Name gcb    -Value Git-Checkout-New-Branch
Set-Alias -Name gcp    -Value Git-Cherry-Pick
Set-Alias -Name gd     -Value Git-Diff
Set-Alias -Name gdca   -Value Git-Diff-Cached
Set-Alias -Name gf     -Value Git-Fetch
Set-Alias -Name gfo    -Value Git-Fetch-Origin
Set-Alias -Name gpull  -Value Git-Pull
Set-Alias -Name gpush  -Value Git-Push
Set-Alias -Name gpushf -Value Git-Push-Force
Set-Alias -Name gr     -Value Git-Remote
Set-Alias -Name grvv   -Value Git-Remote-Verbose
Set-Alias -Name grb    -Value Git-Rebase
Set-Alias -Name grbi   -Value Git-Rebase-Interactive
Set-Alias -Name grba   -Value Git-Rebase-Abort
Set-Alias -Name grbc   -Value Git-Rebase-Continue
Set-Alias -Name gsh    -Value Git-Show
Set-Alias -Name gsta   -Value Git-Stash
Set-Alias -Name gstp   -Value Git-Stash-Pop
Set-Alias -Name gstd   -Value Git-Stash-Drop
Set-Alias -Name gstl   -Value Git-Stash-List
Set-Alias -Name gwta   -Value Git-Worktree-Add
Set-Alias -Name gwtl   -Value Git-Worktree-List
Set-Alias -Name gwtp   -Value Git-Worktree-Prune

Set-PoshPrompt -Theme robbyrussel
