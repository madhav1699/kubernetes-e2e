
git commands topics
To intialize git
To Add files to staging area
To check the status of files
To check the difference between files
To commit files to local repository
To check the commit history
To check the details of a commit
To set user name and email for git configuration
To reset changes in git

Brnch concept
Stash concept

Remote repository concept
Tag concept



yum install git -y
git --version or git -v

git init
git init -b branchname

git add filename
git add filename1 filename2
git add .

git status

git diff
git diff --staged

git commit -m "commit message" filename
git commit -m "commit message" filename1 filename2
git commit -m "commit message" .

git log
git log -1
git log -2
git log --oneline
git log --oneline -2
git log --pretty=oneline
git log --pretty=format:"%h - %an, %ar : %s"
git log --graph --oneline
git log --graph --oneline --all

git show
git show commitID
git show commitID --name-only
git show commitID --name-status
git show commitID --stat

git config user.name "username"
git config user.email "useremail@example.com"

git reset --soft HEAD~1
git reset --hard HEAD~1
git reset --soft commitID
git reset --hard commitID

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
git diff branchname


git stash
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



git tag
git tag v1.0
git tag -a v1.0 -m "version 1.0"
git tag show v1.0
git tag -d v1.0
git push origin v1.0
git push origin --tags
git push origin --delete v1.0





   