### **Date: 21/07/2026**
---- 
- *git ignore* a file from cache , if already tracked but later i added in .gitignore file
	- so the git will continuesly track , for avoid this 
	- remove from git's cache 
```c
git rm --cached -r folder/
			/// OR
git rm --cached file
```
---
### **git status**
- to check is anything need to stash , or working tree is clean? 
	- why?
		- so i can perf next operations without conflicts
### *git rebase*
- why rebase?
	- eg: i have commits **'A-B-C-D'** , but after some timess i have a situation to edit the commit *B*, so what i do will be use rebase ,
	- so after rebase **'A-B(ED)-C'-D'** what's happened here is  i edited B and recommited  and also **re-based** whats meant rebased?
		- re-*base* means changing the *parent commit* of the commit , 
		- *B's* parent commit is *A* also C=>B,D=>C but after rebase the contents will be same of the *C and D* but C now have new parent *B(ED)* which is rewrited content but **commit_id** changed, so each *commit's parent id will be changed* , that's why *re-base*.
		```c
=================
git rebase -i // for get the commits in terminal , select commit whichever need to edit , change from pick to edit (change text) and save. 
=================
or
=================
git rebase -i ljs9834^ //  which shows the git history from that commit
=================

next 

so in ui shows stopped at that commit , now edit the file whichever in that commit 

next 
stage that file only

=================
git add /file.dart
git commit --amend --no-edit
	-- what this line does means git commit but --amend used:
		means add the current changes in the latest commit ,if our head is in C,  so no A-B-C-D , instead it will be A-B-C^ , so that file or that change include in that case
		--what about --no-edit ?
			means no need to modify the commit msg, so no warnings to add the new commit msg of that commit.

-- but here have some diff, here already paused at another commit (rebase -i ijsfk23^ and changed to edit as.) so now i add --amend it will add in that commit instead of latest one.
=================
```

| Situation                                  | Use Rebase?  |
| ------------------------------------------ | ------------ |
| Remove a secret from an old commit         | ✅ Yes        |
| Edit an old commit                         | ✅ Yes        |
| Change a commit message                    | ✅ Yes        |
| Squash commits                             | ✅ Yes        |
| Delete a commit                            | ✅ Yes        |
| Keep feature branch up to date with main   | ✅ Yes        |
| Clean commit history before PR             | ✅ Yes        |
| Rewrite commits already shared with others | ❌ Usually no |

