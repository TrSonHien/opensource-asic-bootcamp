# 🐧 Module 01: Linux, the command line, and Git

Sort files, search a tool log, and run a script from an archive. You don't need to know Verilog or install any chip design tools for this module.

## ✅ Pre-flight checklist

> [!WARNING]
> **Back up your files before changing any disk partitions.** If you plan to install Ubuntu alongside Windows (dual boot), copy important files to a separate drive and open a few from that drive to check the backup. Save your BitLocker recovery key somewhere safe, separate from the computer.
>
> **Before partitioning the Windows drive, turn off BitLocker (or Device Encryption) and wait for decryption to finish.** Suspending it is not enough. Never choose **Erase disk** if you want to keep Windows. If the options are unclear or your school manages encryption, stop and ask your mentor before changing partitions.

- [ ] Boot into Linux. If you still need to set up dual boot, read [Ubuntu's BitLocker guide](https://ubuntu.com/desktop/docs/en/latest/how-to/turn-off-bitlocker-in-windows/) and [Ubuntu's installation guide](https://ubuntu.com/desktop/docs/en/latest/tutorial/install-ubuntu-desktop/). If Linux is already installed, do not repartition for this module.

## 🔀 Stage 0: Set up Git before Lab 01

Watch these three lessons from the [TITV Git & GitHub playlist](http://www.youtube.com/playlist?list=PLyxSzL3F7485Xgn7novgNxnou8QU6i485), then complete the setup below. Save the commit and push lessons for your first submission in Lab 01.

| Lesson | What to focus on |
| --- | --- |
| [Lesson 01: Introduction to Git](http://www.youtube.com/watch?v=beuKZ9PW_rI) | Learn how version control records changes so you can review what changed over time. |
| [Lesson 02: Installing & Configuring Git](http://www.youtube.com/watch?v=4FjgUp0zgcM) | Follow the Linux setup. Use the `git config` commands in the SSH setup below to set your commit name and email. |
| [Lesson 11: Working with Git Branches](http://www.youtube.com/watch?v=7YvAs3RrDng) | Learn to create and switch to your personal `student/<name>` branch. |

> [!TIP]
> Skip Lesson 03: it repeats file and folder commands covered in the Linux lessons. Skip Git GUI tools, including GitHub Desktop and the Git controls in VS Code. Use the terminal for Git in this module.

## 🔑 GitHub SSH setup

Open Terminal and run `git --version`. If Git is missing on Ubuntu, run `sudo apt update`, then `sudo apt install git`. Use `sudo` for installation only, not for the labs.

SSH lets GitHub recognize your computer using two files: a public key you add to GitHub and a private key that stays on your computer.

> [!IMPORTANT]
> Copy only the public key (the file ending in `.pub`). Never share or commit the private key. Enter the key's passphrase in your terminal, not in a message.

1. Run `ls -a ~/.ssh` to check for existing keys. It's fine if the folder doesn't exist. If you already have a key, follow [GitHub's guide to checking and reusing keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/checking-for-existing-ssh-keys). Do not overwrite a key.
2. If you need a new key, replace the example email with your own or your GitHub no-reply address, then run `ssh-keygen -t ed25519 -C "your-email@example.com"`. Accept the default filename if it is unused and choose a passphrase.
3. Run `cat ~/.ssh/id_ed25519.pub` (adjust the name if needed). Copy the output to **GitHub → Settings → SSH and GPG keys → New SSH key**. If you don't want to re-enter the passphrase during your session, follow [GitHub's SSH agent instructions](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent?platform=linux).
4. Run `ssh -T git@github.com`. If SSH asks whether to trust GitHub, compare the fingerprint with [GitHub's published fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) before typing `yes`. A message beginning with `Hi` and naming your account means it worked, even if it says there is no shell access.
5. Accept your mentor's collaborator invitation if you haven't already. You need write access to push your branch. Clone the repository into your home folder and open it:

   ```bash
   cd ~
   git clone git@github.com:TrSonHien/opensource-asic-bootcamp.git
   cd opensource-asic-bootcamp
   ```

6. Set your Git name and commit email for this repository, replacing both example values. Use [your GitHub no-reply address](https://docs.github.com/en/account-and-profile/how-tos/email-preferences/setting-your-commit-email-address) if you want to keep your email private.

   ```bash
   git config user.name "Your Name"
   git config user.email "your-email@example.com"
   ```

7. Follow [Create your student branch](../README.md#create-your-student-branch) before editing any files.

## 📺 Study guide

Work through the stages in order. Watch only the assigned videos; each lab lists its own. In the [Linux playlist](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq), look for `Lesson` or `Bài` followed by the number.

1. [Lab 01: Workspace cleanup](lab01_workspace_cleanup/README.md)
2. [Lab 02: EDA log hunting](lab02_eda_log_hunting/README.md)
3. [Lab 03: Archives and permissions](lab03_archive_and_permissions/README.md)
4. Watch Lesson 39 for Visual Studio Code. Lessons 19–20 on `vi` are optional. No lab required.

If you try `vi`, press `Esc` before typing `:q!` to quit without saving or `:wq` to save and quit. Press `Enter` to run the command.

## 🧪 Mentor check

On the student's branch, run this command from the repository root:

```bash
./scripts/grade_module01.sh
```

The grader reads the checked-out files without running the student's lab script. It reports each lab separately and exits with status `0` if all pass or `1` if any check fails.
