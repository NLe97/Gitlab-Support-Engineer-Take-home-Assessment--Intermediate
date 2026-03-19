# 3. The Git commit graph below shows the output of `git log --all --decorate --oneline --graph`. What sequence of Git commands would result in this commit graph when starting from an empty directory?

```
* 3ceaba9 (HEAD -> main) fourth commit
*   6b5b81f Merge
|\
| * 9f22672 (feature-branch) awesome feature
* | 572982b third commit
|/
* 87acf21 second commit
* 5662bb5 first commit
```

## Answer

First off, I can see that the graph has two branches: one for the `Main Branch` and one for the `Feature Branch`

So looking at the Git Commit Graph above I will provide the following sequence of Git Commit that were used to get the result shown:

Please note: I am taking into consideration that the user has already added their Git User as part of the first commit:

```
git config: git config-global user.name "[name]" -> use this command to set your username and the email associated with the Git account to incorporate to further commits made later on

# Intialize the repository for Git
git init
```

First Commit Command Sequence:
```
# We need to add the files to the first commit for this Git Repository:
git add .

# When we commit new files from stagging to the main branch, we should add a message describing what we are doing in the commit:
git commit -m "Main - first commit"

# Please note this is an extra step as we need to remote add the local repo to Gitlab or a repo hosting service: Make sure to have your account set up first
git remote add origin https://gitlab.com/<username>/gitlab.git
git push -u origin main: Push
```

Second Commit Command Sequence (Very Similar to the First Commit):
```
git add .
git commit -m "Main -second commit"
git push -u origin main
```

Feature Branch: add this point after the second commit to the Main Branch another Dev might want to check out a branch in order to implement a new feature, so here it would be best to use the `checkout` command to create a feature branch and git `pull` to get the latest version of the Main branch code to your local repo, where we can implement this code safely without breaking the code in the main branch:

```
git checkout -b feature-branch
git pull origin main

#Add new features
git add .
git commit -m "Feature-branch: first commit "
git push -u origin feature-branch
```

Third Commit Command Sequence: 
```
# Switch back to the Main Branch
git checkout main

# We're adding any changes made to the Main Branch using the following command: noted no merging is occuring at this step
git add .
git commit -m "Main - third commit"
git push -u origin main
```

Merging feature branch and main branch:
```
# Switch back to the feature branch
git checkout feature-branch

# Use the following command to merge to the main branch
git merge main

# When a merge conflict arises due to the two branches having two different commits from the previous commit steps previously, we can try to resolve by checking the repo files on an IDE or trying to the rebase command since the commits from the branches are not aligned.
# after resolving the commit via the method described before we can follow through with the following command:

git add .
git commit -m "feature-branch: resolved conflicts, merge with main branch"
git push -u origin feature-branch
git merge main
```
Fourth Commit Command Sequences:

```
# From here we need to make sure that we are back on the main branch
git checkout main

# From here if we have any additional changes after the merge step from the Feature Branch please use the following:
git add .git commit -m "Main- Fourth Commit"
git push -u origin main
```

# Source: 

* Gitlab Git tutorial: https://docs.gitlab.com/ee/tutorials/make_first_git_commit/
* Git Commit: https://github.com/git-guides/git-commit
* Git checkout: https://git-scm.com/docs/git-checkout
* Git pull: https://git-scm.com/docs/git-pull
* Git rebase: https://git-scm.com/docs/git-rebase