# 🗂️ Lab 01: Workspace cleanup

## 📺 Required Pre-Lab Videos

Watch these three lessons before opening the terminal for this lab.

| Lesson | Video |
| :---: | --- |
| 06 | [Linux Directory Structure (find Lesson 06 in the playlist)](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq) |
| 07 | [Terminal & Command Syntax](http://www.youtube.com/watch?v=ddTQpPxKQSU) |
| 10 | [File & Directory Management](http://www.youtube.com/watch?v=vQzBCmzuSzs) |

## 🎯 Your task

Sort the files in `messy_workspace/` into three folders. You don't need to read or run the Verilog practice files. Start from the repository root:

```bash
cd 01-linux-git-starter/lab01_workspace_cleanup/messy_workspace/
pwd
ls
```

Use only `mkdir` to create folders, `mv` to move files, `cp` to copy if needed, and `rm` to delete. Don't use a file manager or edit the files. Create all three folders **inside** `messy_workspace/`.

| Folder | Files to put there |
| --- | --- |
| `rtl/` | Design files ending in `.v`, except testbenches |
| `tb/` | Testbenches: files ending in `_tb.v` |
| `logs/` | Log files ending in `.log` |

> [!TIP]
> Move the testbenches first. A pattern like `*.v` matches them too.

Delete every `.tmp` file in `messy_workspace/`.

> [!WARNING]
> Check which files match before using `rm`. It doesn't send files to the trash. Do not delete the workspace or use `rm -r`.

## ✅ Check and submit

1. Run `ls -a` and `ls rtl tb logs`. Make sure the workspace contains only the three folders, with each original design, testbench, and log file in the right place. Don't leave any copies behind.
2. While still in `messy_workspace/`, run `git add -A -- .` to stage moves and deletions in that folder only.
3. Follow the [Git submission workflow](../../README.md#git-submission-workflow) to review, commit, and push on your student branch.
