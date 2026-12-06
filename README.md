# 🚀 Open-source ASIC bootcamp

![Track: RTL-to-GDSII](https://img.shields.io/badge/Track-RTL--to--GDSII-2563EB?style=flat-square)
![Tools: LibreLane | Verilog | Linux](https://img.shields.io/badge/Tools-LibreLane%20%7C%20Verilog%20%7C%20Linux-7C3AED?style=flat-square)
![Level: Beginner](https://img.shields.io/badge/Level-Beginner-B45309?style=flat-square)
![Status: Active](https://img.shields.io/badge/Status-Active-15803D?style=flat-square)

A 10-month mentorship for students who have never coded or used Linux. Start at the terminal and work toward a digital ASIC, a chip built for a specific job. You'll go from RTL (code that describes the circuit) to GDSII (the file that describes its physical layout). You'll use LibreLane/OpenLane to build the layout and KLayout to inspect it.

**Start here:** [Module 01: Linux, the command line, and Git](01-linux-git-starter/README.md)

## 🎯 Final deliverables

| Deliverable | What you'll produce |
| --- | --- |
| Signoff-clean GDSII | A layout with zero design rule check (DRC) violations and zero layout-versus-schematic (LVS) mismatches. DRC checks the layout against fabrication rules. LVS checks that it matches the intended circuit. |
| GitHub portfolio | Source files, results, and instructions someone else can follow. |
| Academic technical report | A report written in LaTeX that explains your design choices and how you verified the results. |

## 🗺️ Roadmap

- [ ] [Module 01: Linux Environment, CLI Mastery & Git Workflow (Active)](01-linux-git-starter/README.md)
- [ ] Module 02: Digital Electronics Fundamentals (Locked)
- [ ] Module 03: Hardware Description with Verilog & Simulation (Locked)
- [ ] Module 04: Full-Flow RTL-to-GDSII with LibreLane & KLayout (Locked)
- [ ] Module 05: Capstone Project & Technical Documentation (Locked)

<a name="git-submission-workflow"></a>

## 🔀 Git submission workflow

> [!IMPORTANT]
> **Never push to `main`.** Always pull the starter material from `main`, work on `student/<name>`, and push only your personal branch.

A branch is a separate line of work. Replace `alex` below with the name you and your mentor agreed on. Run the commands inside your local copy of this repository.

### 🌱 Create your branch (once)

```bash
git switch main
git pull --ff-only origin main
git switch -c student/alex
```

### 🔄 Update before a new lab

Run `git status` first. If you have unfinished edits, finish and commit them on your student branch before switching. Then update your local `main` and bring those changes into your existing branch:

```bash
git switch main
git pull --ff-only origin main
git switch student/alex
git merge main
```

If Git reports a conflict, stop and ask your mentor.

### 📤 Submit your work

Run `git status` to see what changed. Use the `git add` command in the lab's README to select what goes into the commit. Then review, commit, and push:

```bash
git diff --cached
git commit -m "Complete Module 01 lab"
git push -u origin student/alex
```

Name the lab you finished in your commit message. Send your mentor your branch name for review.

> [!TIP]
> If `git diff --cached` opens a scrollable view, press `q` to close it.

## 💬 Asking for help

Include all three:

1. The exact command you ran. Copy it as written.
2. The full error message, or a screenshot that shows the whole error. Hide passwords, tokens, and other private information.
3. At least one thing you already tried and what happened.
