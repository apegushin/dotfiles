Import-Module posh-git
Import-Module oh-my-posh

# cd aliases
Function cd_athena_tests { Set-Location -Path C:\Users\anpegush\src\os\src\sdktools\srvperf\PerfBAGs\Tests\ }
Function cd_src { Set-Location -Path C:\Users\anpegush\src }
Function cd_dotfiles { Set-Location -Path C:\Users\anpegush\dotfiles }

Set-Alias -Name DF   -Value cd_dotfiles
Set-Alias -Name S    -Value cd_src
Set-Alias -Name AT   -Value cd_athena_tests

# git aliases
Function git_status { git status }
Function git_log { git log }
Function git_add { git add }
Function git_branch { git branch }
Function git_branch_vv { git branch -vv }
Function git_branch_r { git branch --remote }
Function git_commit_a { git commit -v -a }
Function git_commit_a_amend { git commit -v -a --amend }
Function git_commit_am([string]$msg) { git commit -a -m $msg }
Function git_checkout { git checkout }
Function git_checkout_branch { git checkout -b }
Function git_cherry_pick { git cherry-pick }
Function git_diff { git diff }
Function git_diff_cached { git diff --cached }
Function git_fetch { git fetch }
Function git_fetch_origin { git fetch origin }
Function git_pull { git pull }
Function git_push { git push }
Function git_push_force { git push --force }
Function git_remote { git remote }
Function git_remote_vv { git remote -vv }
Function git_rebase { git rebase }
Function git_rebase_interactive { git rebase -i }
Function git_rebase_abort { git rebase --abort }
Function git_rebase_continue { git rebase --continue }
Function git_show { git show }
Function git_stash { git stash }
Function git_stash_pop { git stash pop }
Function git_stash_drop { git stash drop }
Function git_stash_list { git stash list }
Function git_worktree_add { git worktree add }
Function git_worktree_list { git worktree list }
Function git_worktree_prune { git worktree prune }

Set-Alias -Name gst  -Value git_status
Set-Alias -Name glg  -Value git_log
Set-Alias -Name ga   -Value git_add
Set-Alias -Name gb   -Value git_branch
Set-Alias -Name gbvv -Value git_branch_vv
Set-Alias -Name gbr  -Value git_branch_r
Set-Alias -Name gca  -Value git_commit_a
Set-Alias -Name gca! -Value git_commit_a_amend
Set-Alias -Name gcam -Value git_commit_am
Set-Alias -Name gco  -Value git_checkout
Set-Alias -Name gcb  -Value git_checkout_branch
Set-Alias -Name gcp  -Value git_cherry_pick
Set-Alias -Name gd   -Value git_diff
Set-Alias -Name gdca -Value git_diff_cached
Set-Alias -Name gf   -Value git_fetch
Set-Alias -Name gfo  -Value git_fetch_origin
Set-Alias -Name gpl  -Value git_pull
Set-Alias -Name gpu  -Value git_push
Set-Alias -Name gpf  -Value git_push_force
Set-Alias -Name grb  -Value git_rebase
Set-Alias -Name grbi -Value git_rebase_interactive
Set-Alias -Name grba -Value git_rebase_abort
Set-Alias -Name grbc -Value git_rebase_continue
Set-Alias -Name gsh  -Value git_show
Set-Alias -Name gsta -Value git_stash
Set-Alias -Name gstp -Value git_stash_pop
Set-Alias -Name gstd -Value git_stash_drop
Set-Alias -Name gstl -Value git_stash_list
Set-Alias -Name gwta -Value git_worktree_add
Set-Alias -Name gwtl -Value git_worktree_list
Set-Alias -Name gwtp -Value git_worktree_prune

Set-PoshPrompt -Theme robbyrussel