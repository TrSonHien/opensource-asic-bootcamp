# Lab 01: Workspace cleanup

Organize the files in `messy_workspace/`. The Verilog files are just practice files; you do not need to read or run them.

1. From the repository root, go to `01-linux-git-starter/lab01_workspace_cleanup/messy_workspace/` using `cd`. Use `pwd` to check where you are and `ls` to see the files.
2. Use only terminal commands to change the workspace: `mkdir` creates a folder, `mv` moves a file, `cp` makes a copy if you need one, and `rm` deletes a file. Do not use a file manager or edit the contents of the files. Create these three folders **inside** `messy_workspace/`:
   - `rtl/` for design files ending in `.v`, except the testbenches.
   - `tb/` for testbenches, the files ending in `_tb.v`. Move them first: they also match `*.v`.
   - `logs/` for files ending in `.log`.
3. Delete every `.tmp` file in `messy_workspace/`. Check which files match before running `rm`; it does not put them in the trash. Do not remove the workspace itself or use `rm -r`.
4. Use `ls -a` and `ls rtl tb logs` to verify that the workspace contains only those three folders, with each original design, testbench, and log file in the right place. Do not leave copies behind.

When you are still in `messy_workspace/`, run `git add -A -- .` to stage the moves and deletions in that folder only. Then follow the [Git submission workflow](../../README.md#git-submission-workflow) to review, commit, and push on your student branch.
