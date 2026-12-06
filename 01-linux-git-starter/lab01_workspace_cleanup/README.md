# 🗂️ Lab 01: Workspace cleanup

## 📺 Required Pre-Lab Videos

Watch these three lessons before opening the terminal for this lab.

| Lesson | Video |
| :---: | --- |
| 06 | [Linux Directory Structure (find Lesson 06 in the playlist)](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq) |
| 07 | [Terminal & Command Syntax](http://www.youtube.com/watch?v=ddTQpPxKQSU) |
| 10 | [File & Directory Management](http://www.youtube.com/watch?v=vQzBCmzuSzs) |

## 💻 5-Minute Terminal Warm-Up

The **shell prompt** is the text you see before typing a command. It may end in `$`. Type only the command, not the `$`, and press `Enter`.

Start in the **repository root**, the main `opensource-asic-bootcamp` folder that contains `README.md` and `01-linux-git-starter/`. If you cloned into your home folder as shown in the setup guide, you can return here from anywhere with the first command below. If you cloned elsewhere, use that folder's full path instead.

```bash
cd ~/opensource-asic-bootcamp
pwd
ls
```

`pwd` shows your current folder. `ls` lists what is in it. `cd` changes folders. You can use `cd ..` to go up one level.

> [!TIP]
> The wildcard `*` matches any sequence of characters. Once you are inside `messy_workspace/`, preview `*.tmp` with `ls -- *.tmp` before using the same pattern with `rm`. If the list includes anything you want to keep, stop. `rm` does not send files to the trash.

## 🎯 Your task

Sort the files in `messy_workspace/` into three folders. You don't need to read or run the Verilog practice files. Start from the repository root:

```bash
cd 01-linux-git-starter/lab01_workspace_cleanup/messy_workspace/
pwd
ls
```

To change files or folders, use only `mkdir`, `mv`, `cp`, and `rm`. You can still navigate and inspect with `cd`, `pwd`, and `ls`. Don't use a file manager or edit the files. Create all three folders **inside** `messy_workspace/`.

| Folder | Files to put there |
| --- | --- |
| `rtl/` | Design files ending in `.v`, except testbenches |
| `tb/` | Testbenches: files ending in `_tb.v` |
| `logs/` | Log files ending in `.log` |

> [!TIP]
> Move the testbenches first. A pattern like `*.v` matches them too.

Delete every `.tmp` file in `messy_workspace/`.

> [!WARNING]
> Do not delete the workspace or use `rm -r`.

## ✅ Check and submit

Before your first submission, watch [Git Lesson 06: Core Git Commands](http://www.youtube.com/watch?v=vdoQnOjOhiQ) and [Git Lesson 20: Pushing to GitHub](http://www.youtube.com/watch?v=q6AxUo-xnx4). Then practice `git add`, `git diff`, `git commit`, and `git push` on the changes you just made. [Lesson 22: Creating Pull Requests](http://www.youtube.com/watch?v=1lEG3eQe9x4) is optional.

1. Run `ls -a` and `ls rtl tb logs`. Make sure the workspace contains only the three folders, with each original design, testbench, and log file in the right place. Don't leave any copies behind.
2. While still in `messy_workspace/`, run `git add -A -- .` to stage moves and deletions in that folder only.
3. Follow [Submit your work](../../README.md#submit-your-work) to review, commit, and push on your student branch.
4. If you're still in `messy_workspace/`, run `cd ../../..` to go back to the repository root before Lab 02. Confirm with `pwd` and `ls`.
