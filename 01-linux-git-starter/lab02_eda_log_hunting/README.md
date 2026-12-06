# Lab 02: EDA log hunting

`sample_synth_sta.log` imitates the messages you might see after Yosys turns a circuit description into a list of connected parts and OpenROAD checks its timing. It is a practice log, not a real tool run. Do not edit it.

From the repository root, enter `01-linux-git-starter/lab02_eda_log_hunting/` using `cd`. Use `cat` to print the log once. Then look at only the beginning or end with `head` and `tail`:

```bash
cat sample_synth_sta.log
head -n 12 sample_synth_sta.log
tail -n 12 sample_synth_sta.log
```

Use `grep` to find lines that contain a word. A pipe (`|`) sends one command's output to the next command. Redirection (`>`) saves that output to a file. For example, this takes the first five `INFO` matches and writes them to a scratch file:

```bash
grep 'INFO' sample_synth_sta.log | head -n 5 > preview.txt
```

`>` replaces the contents if the file already exists. Use it on a scratch file, not the source log or your submission template. Do not commit `preview.txt`.

## What to submit

Use `grep`, a pipe, and redirection while you search and save results. `grep -c` counts matching **lines**. Searches are case-sensitive unless you add `-i`.

1. Find the total number of lines containing uppercase `WARNING`. Put just the number after `WARNING count: ` in `submission.txt`.
2. Find all lines containing uppercase `ERROR`. Paste the complete lines in their original order, each on its own line directly below `ERROR lines:`. Do not add line numbers or bullet points.
3. Find the exact Worst Negative Slack summary line and paste it directly below `WNS line:`. Slack measures how early or late a signal arrives compared with its timing requirement; negative slack means it arrives late. In this log the summary starts with lowercase `wns`.

Keep the three labels in the template, replace each placeholder, and leave no extra lines. To edit in the terminal, try `nano submission.txt`. In Nano, press `Ctrl+O` and `Enter` to save, then `Ctrl+X` to exit. If Nano is not installed, use a plain text editor.

Run `cat submission.txt` to read back your answers. From this lab folder, stage only the answer file with `git add -- submission.txt`. Then follow the [Git submission workflow](../../README.md#git-submission-workflow) to review, commit, and push on your student branch.
