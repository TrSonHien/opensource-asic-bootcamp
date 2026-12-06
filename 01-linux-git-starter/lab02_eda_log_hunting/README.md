# 🔎 Lab 02: EDA log hunting

**Where to start:** Open the repository root (the folder containing `README.md` and `01-linux-git-starter/`). If you're still in Lab 01's `messy_workspace/`, run `cd ../../..` first. Use `pwd` to check where you are. Later, from inside the Lab 02 folder, run `cd ../..` to return to the root.

## 📺 Required Pre-Lab Videos

Watch these three lessons before searching the log.

| Lesson | Video |
| :---: | --- |
| 12 | [Viewing File Contents](https://www.youtube.com/watch?v=gpPTwflv-kA) |
| 13 | [I/O Redirection & Pipelines](http://www.youtube.com/watch?v=1ZzFMuQPGd0) |
| 14 | [Searching with `grep` (find Lesson 14 in the playlist)](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq) |

## 🛠️ Read and search the log

`sample_synth_sta.log` imitates what you might see after Yosys turns a circuit description into a list of connected parts and OpenROAD checks its timing. It's a practice log, not a real tool run. Do not edit it.

From the repository root, change to the lab folder. Use `head` to see how the tool run starts and `tail` to see how it ends without printing the full log:

```bash
cd 01-linux-git-starter/lab02_eda_log_hunting/
head -n 12 sample_synth_sta.log
tail -n 12 sample_synth_sta.log
```

Use `grep` to find lines that contain a word. The pipe (`|`) sends one command's output to the next, and `>` saves the output to a file. This example saves the first five `INFO` matches to a scratch file:

```bash
grep 'INFO' sample_synth_sta.log | head -n 5 > preview.txt
```

> [!WARNING]
> `>` replaces the contents of an existing file. Send output to a scratch file, not the source log or your submission template. Git ignores `preview.txt`.

## 🎯 Record your findings

Use `grep`, a pipe, and redirection as you search and save results. Fill in `submission.txt` using the labels already in the file:

| Template label | What to write |
| --- | --- |
| `WARNING count:` | The number of lines containing uppercase `WARNING`. Write just the number after the label. |
| `ERROR lines:` | Every line containing uppercase `ERROR`, directly below the label. Keep the original order and copy each line in full, with no added bullets or line numbers. |
| `WNS line:` | The exact Worst Negative Slack summary line, directly below the label. It starts with lowercase `wns`. |

> [!TIP]
> `grep -c` counts matching lines, not individual matches. Searches are case-sensitive unless you add `-i`.

**Ungraded reflection:** For a setup timing check, `slack = required time − arrival time`. If WNS is negative, data on the worst path arrived after its deadline. In one sentence, explain that in your own words in your notes, not in `submission.txt`.

## ✅ Check and submit

1. Keep the three labels and replace each placeholder. Leave no extra lines. You can edit with `nano submission.txt`: press `Ctrl+O` and `Enter` to save, then `Ctrl+X` to exit. If Nano isn't installed, use a plain text editor.
2. Read back your answers with `cat submission.txt`. From this lab folder, run `git add -- submission.txt` to stage only the answer file.
3. Follow [Submit your work](../../README.md#submit-your-work) to review, commit, and push on your student branch.
