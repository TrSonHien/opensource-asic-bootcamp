# Lab 03: Archives and permissions

An archive bundles files together; the `.gz` suffix means the bundle is compressed. This archive contains one Bash script, a text file with commands. The script is readable but has no execute permission when you extract it.

From the repository root, enter `01-linux-git-starter/lab03_archive_and_permissions/` with `cd`. List the archive contents, then extract the script and inspect it:

```bash
tar -tzf eda_task.tar.gz
tar -xzpf eda_task.tar.gz
ls -l run_check.sh
cat run_check.sh
```

In `tar`, `-t` lists the contents, `-x` extracts them, `-z` handles gzip compression, `-p` keeps the stored permissions during extraction, and `-f` names the archive. The first field from `ls -l` should be `-rw-r--r--` (mode `644`): the owner can read and write; everyone else can only read. There is no `x` for execute.

Give the script execute permission and run it from this directory:

```bash
chmod +x run_check.sh
ls -l run_check.sh
./run_check.sh
cat lab03_output.txt
```

Look for an `x` in the permissions. The `./` tells the shell to run the script in the current directory. The output file contains a completion message, the current date, and the hostname, which is your computer's name. If the hostname contains personal information, check with your mentor before pushing it to this public repository.

Commit only the output file for this lab. From the lab folder, run `git add -- lab03_output.txt`, then follow the [Git submission workflow](../../README.md#git-submission-workflow) to review, commit, and push on your student branch. Leave `eda_task.tar.gz` unchanged.
