

git realtime working flow

1. Checkout the latest main/master branch
        ↓
2. Pull the latest code to your local repository
        ↓
3. Create a new bugfix branch
   (Example: bugfix/login-error)
        ↓
4. Make the required code changes
        ↓
5. Test the changes locally
        ↓
6. Stage and commit the changes
        ↓
7. Push the bugfix branch to the remote repository
        ↓
8. Create a Pull Request (PR) from the bugfix branch to main/master
        ↓
9. Add reviewers
        ↓
10. Reviewers approve the PR
        ↓
11. Merge the PR into main/master
        ↓
    Create a new release tag (optional)
        ↓
 12. Pull the updated main/master branch locally and delete the bugfix branch (optional)


git commands topics
To intialize git
To Add files to staging area
To check the status of files
To check the difference between files
To commit files to local repository and ammend files
To check the commit history
To check the details of a commit
To set user name and email for git configuration
To reset changes in git

Branch concept
Stash concept

Remote repository concept
Tag concept
merge conflict concept

PAT/SSH concept and credential caching concept
PR request adding reviewers and merging concept
individual private repo creation and adding collaborators concept
organization repo creation and adding members concept



yum install git -y
git --version or git -v

git init  # initialize a new git repository in the current directory
git init -b branchname #initialize a new git repository in the current directory with a specific branch name

git add filename # add a specific file to the staging area
git add filename1 filename2 # add multiple files to the staging area
git add . # add all changes to the staging area

git status # check the status of files in the working directory and staging area

git diff # check the difference between the working directory and the staging area
git diff --staged # check the difference between the staging area and the last commit
git diff commitID1 commitID2 # check the difference between two commits


git commit -m "commit message" filename # commit a specific file to the local repository with a message
git commit -m "commit message" filename1 filename2 # commit multiple files to the local repository with a message
git commit -m "commit message" . # commit all changes to the local repository with a message

git commit --amend --no-edit
git commit --amend -m "message" .
git commit --amend -m "message" filename
git commit --amend -m --author 'madhav<mahav@gmail.com>'

git log         # show the commit history of the current branch with details
git log -1      # show the last commit of the current branch with details
git log -2      # show the last two commits of the current branch with details
git log --oneline # show the commit history of the current branch in a single line format
git log --oneline -2
git log --pretty=oneline
git log --pretty=format:"%h - %an, %ar : %s"
git log --graph --oneline #show the commit history of the current branch in a graphical format with a single line format
git log --graph --oneline --all

git show                                #show the details of a last commit in the current branch
git show commitID                       #show the details of a specific commit in the current branch
git show commitID --name-only           #show the names of the files changed in a specific commit in the current branch
git show commitID --name-status         #show the names and status of the files changed in a specific commit in the current branch
git show commitID --stat                # shows the specific commit details with the summary of changes made in that commit, including the number of files changed, the number of insertions and deletions, and the names of the files that were modified.

git config user.name "username"                         #set the user name for your repository
git config user.email "useremail@example.com"

git config --local user.name "username"
git config --local user.email "useremail@example.com"
git config --local --list

git config --global user.name "username"
git config --global user.email "useremail@example.com"
git config --global --list

git config --system user.name "username"

git config --global --unset user.name
git config --global --unset user.email


git clean -n  # dry run which files will be deleted from working directory
git clean -f  # force delete untracked files from working directory
git clean -fd # force delete untracked files and directories from working directory
git clean -fx # force delete untracked files and ignored files from working directory
git clean -fdx # force delete untracked files, ignored files and directories from working directory

# it works atleast for one commit has been made in the repository and file is tracked by git
git restore filename # restore file to last committed state in working directory
git restore . # restore all files to last committed state in working directory

git reset HEAD filename # unstage file from staging area to working directory without data loss
git reset HEAD . # unstage all files from staging area without data loss
git reset HEAD~1 # unstage last commit from staging area without data loss

git reset --soft HEAD~1 # Undo the last commit and keep all changes staged.
git reset --hard HEAD~1 # Undo the last commit and discard all its changes (staging area + working directory).
git reset --soft commitID # Undo a specific commit and keep all changes staged.
git reset --hard commitID # Undo a specific commit and discard all its changes (staging area + working directory).

git revert commitID # Create a new commit that undoes the changes made in a specific commit.
git reflog # View the history of all the changes made in the repository, including commits that have been reset or reverted.
git cherry-pick commitID # Apply the changes introduced by a specific commit to the current branch.

git branch
git branch -a
git branch -v
git branch branchname
git checkout branchname
git checkout -b branchname
git switch branchname
git switch -c branchname
git branch -d branchname
git branch -D branchname
git branch -m oldbranchname newbranchname
git merge branchname
git branch --merged
git branch --no-merged
git diff branchname                # check the difference between the current branch and a specific branch
git diff branchname1 branchname2   # check the difference between two specific branches in the current branch
git diff HEAD origin/branchname    # check the difference between the current branch and a specific remote branch
git diff HEAD branchname
git diff HEAD branchname1 branchname2

git log commitID  # show the details of a specific commit in the current branch
git log commitID1..commitID2 # show the details of commits between two specific commits in the current branch
git log HEAD..branchname # show the details of commits between the current branch and a specific branch
git log branchname1..branchname2 # show the details of commits between two specific branches in the current branch



git stash               # save the changes in the working directory and staging area to a new stash
git stash save "stash message" # save the changes in the working directory and staging area to a new stash with a message
git stash list          # list all the stashes in the repository
git stash show          # show the changes in the last stash                    
git stah apply
git stash list
git stash show
git stash show stahID
git stash apply stahID
git stash pop
git stash pop stahID
git stash drop stahID
git stash clear
git stash branch branchname 
git stash --all
git stash --include-untracked


git remote add origin remoteURL
git remote -v
git remote show origin
git remote remove origin
git remote rename origin newname

git clone remoteURL
git pull origin branchname
git push -u origin branchname
git push -u origin branch1 branch2
git push -u origin --all
git fetch origin branchname
git merge origin branchname
git push origin --delete branchname


#git tag is bookmark for a specific commit in git repository. 
#It is used to mark a specific point in history as important. 
#Tags are generally used to capture a point in history that is used for a marked version release (v1.0, v2.0 etc). 
#There are two types of tags: lightweight and annotated.


# Tag cannot be modified once created. If you want to change the tag, you need to delete the existing tag and create a new one.
git tag #list all tags in the repository
git tag v1.0   # tagging the latest commit with v1.0
git tag v1.0 commitID # tagging a specific commit with v1.0
git tag -a v1.0 -m "version 1.0"
git tag -a v1.0 -m "version 1.0" commitID
git tag show v1.0
git tag -d v1.0
git push origin v1.0 
git push origin v1.0 commitID
git push origin --tags
git push origin --delete v1.0
