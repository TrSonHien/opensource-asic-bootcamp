# Module 01: Linux, the command line, and Git

You will sort files, search a tool log, and run a script from an archive. You do not need Verilog, a chip design tool, or any coding experience for these labs.

## Pre-flight checklist

- [ ] **BACK UP your files before changing disk partitions.** If you are installing Ubuntu alongside Windows (dual boot), copy your important files to another drive and open a few from that drive to check the backup. Keep your BitLocker recovery key somewhere safe and separate from the computer.
- [ ] **Before partitioning the Windows drive, turn off Windows BitLocker (or Device Encryption) and wait for decryption to finish.** Do not just suspend it. Use [Ubuntu's BitLocker guide](https://ubuntu.com/desktop/docs/en/latest/how-to/turn-off-bitlocker-in-windows/) and [Ubuntu's installation guide](https://ubuntu.com/desktop/docs/en/latest/tutorial/install-ubuntu-desktop/). Never choose **Erase disk** if you want to keep Windows. If the options are unclear or encryption is managed by your school, stop and ask your mentor before touching the partitions. If Linux is already installed, do not repartition for this module.
- [ ] Boot into Linux and open Terminal. Run `git --version`. If Git is missing on Ubuntu, install it with `sudo apt update` and then `sudo apt install git`. Only use `sudo` for installation, not for the labs.
- [ ] Set up your GitHub SSH key and clone the repository using the steps below.

## GitHub SSH setup

SSH lets GitHub recognize your computer using a pair of files: a public key you can share with GitHub, and a private key that stays on your computer.

1. Run `ls -a ~/.ssh` to check for existing keys. If the folder does not exist, that is fine. If you already have a key, follow [GitHub's guide to checking and reusing keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/checking-for-existing-ssh-keys). Do not overwrite a key.
2. If you need a new key, run `ssh-keygen -t ed25519 -C "your-email@example.com"` with your own email or GitHub no-reply address as the label. Accept the default file name if it is unused and choose a passphrase. If SSH asks for the passphrase later, enter it in your terminal, not in a message.
3. Run `cat ~/.ssh/id_ed25519.pub` (adjust the name if you used a different key). Copy that line to **GitHub → Settings → SSH and GPG keys → New SSH key**. Copy only the `.pub` file. Never share or commit the private file without `.pub`. If you want the computer to remember the passphrase during your session, follow [GitHub's SSH agent instructions](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent?platform=linux).
4. Run `ssh -T git@github.com`. If SSH asks whether to trust GitHub, compare the fingerprint with [GitHub's published fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) before typing `yes`. A message beginning `Hi` and naming your GitHub account means it worked, even if the rest of the message says there is no shell access.
5. Accept your mentor's collaborator invitation if you have not already. You need write access to push your personal branch. Run these commands once to get your local copy:

   ```bash
   git clone git@github.com:TrSonHien/opensource-asic-bootcamp.git
   cd opensource-asic-bootcamp
   ```

6. Set your Git name and commit email for this repository. Replace both example values. Use the [GitHub no-reply address from your account settings](https://docs.github.com/en/account-and-profile/how-tos/email-preferences/setting-your-commit-email-address) if you want to keep your email private.

   ```bash
   git config user.name "Your Name"
   git config user.email "your-email@example.com"
   ```

   Follow the [Git submission workflow](../README.md#git-submission-workflow) to create and switch to your `student/<name>` branch before changing any lab files.

## Study guide

Open the [Linux lesson playlist](https://www.youtube.com/playlist?list=PLyxSzL3F74878husgCe4IF6iJNSCjYTGq). Look for `Lesson` or `Bài` followed by the lesson number in the video title. **Watch only the lessons listed here and skip the rest.** Do each lab before starting the next stage.

1. **Stage 1:** Watch Lessons **06, 07, and 10** (directory structure, the terminal, and file management). Then do [Lab 01: Workspace cleanup](lab01_workspace_cleanup/README.md).
2. **Stage 2:** Watch Lessons **12, 13, and 14** (reading files, pipes and redirection, and `grep`). Then do [Lab 02: EDA log hunting](lab02_eda_log_hunting/README.md).
3. **Stage 3:** Watch Lessons **18 and 30** (archives and file permissions). Then do [Lab 03: Archives and permissions](lab03_archive_and_permissions/README.md).
4. **Stage 4:** Watch Lesson **39** for Visual Studio Code. You may skim Lessons **19–20** for `vi` exit commands: press `Esc`, then type `:q!` and press `Enter` to quit without saving, or use `:wq` to save and quit. No lab is required.

## Mentor check

On the student's branch, review the changes first, including that the grader itself and the sample log were not edited. From the repository root, run `./scripts/grade_module01.sh`. It reads the checked-out files without running the student's lab script. It reports each lab and exits with status `1` if any check fails or `0` if all pass.
