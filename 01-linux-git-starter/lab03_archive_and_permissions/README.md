# 📦 Lab 03: Archives and permissions

**Where to start:** Open the repository root (the folder containing `README.md` and `01-linux-git-starter/`). If you're still in the Lab 02 folder, run `cd ../..` first. Use `pwd` to check where you are. When you finish Lab 03, run `cd ../..` from the Lab 03 folder to return to the root.

## 📺 Required Pre-Lab Videos

Watch both lessons before extracting the archive.

| Lesson | Video |
| :---: | --- |
| 18 | [Archiving & Compression (`tar`, `gzip`) (find Lesson 18 in the playlist)](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq) |
| 30 | [File & Directory Permissions (`chmod`)](https://www.youtube.com/watch?v=y57GxrTH7Mo) |

## 🛠️ Extract and inspect

An archive bundles files together. The `.gz` suffix means the bundle is compressed. This archive contains one Bash script, a text file with commands. It starts out readable but not executable.

From the repository root, enter the lab folder. List the archive contents, then extract and read the script:

```bash
cd 01-linux-git-starter/lab03_archive_and_permissions/
tar -tzf eda_task.tar.gz
tar -xzpf eda_task.tar.gz
ls -l run_check.sh
cat run_check.sh
```

| `tar` flag | What it does |
| --- | --- |
| `-t` | Lists what's inside the archive |
| `-x` | Extracts files from the archive |
| `-z` | Handles gzip compression |
| `-p` | Keeps the stored permissions during extraction |
| `-f` | Takes the archive filename as its next argument |

> [!NOTE]
> The first field from `ls -l` should be `-rw-r--r--` (mode `644`). The owner can read and write; everyone else can only read. There is no `x` for execute.

## ▶️ Give permission and run

Give the script execute permission and run it from this lab folder:

```bash
chmod +x run_check.sh
ls -l run_check.sh
./run_check.sh
cat lab03_output.txt
```

Look for an `x` in the permissions. The `./` tells the shell to run the script in the current folder. Your output should look like this, with the date, time, and time zone from your run:

```text
Congratulations! You completed Lab 03.
Date: 2026-01-15 14:20:05 UTC
Hostname: student-linux-box
```

> [!NOTE]
> `student-linux-box` is a fixed label. The script does not read your real hostname (your computer's name), so leave the label as shown when you submit to this public repository.

## ✅ Check and submit

1. Check that `lab03_output.txt` has the completion message, the date, and the fixed label.
2. From this lab folder, run `git add -- lab03_output.txt`. Stage only the output file. Leave `eda_task.tar.gz` unchanged and don't add the extracted script.
3. Follow [Submit your work](../../README.md#submit-your-work) to review, commit, and push on your student branch.
