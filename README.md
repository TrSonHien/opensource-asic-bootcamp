# Open-source ASIC bootcamp

This 10-month mentorship starts with no coding or Linux experience. The goal is to design a digital ASIC (a chip built for a specific job) and take it from RTL, a code description of the circuit, to GDSII, the file that describes its physical layout. You will use open-source electronic design automation (EDA) tools: LibreLane/OpenLane to build the layout and KLayout to inspect it.

## Final deliverables

- A signoff-clean GDSII layout: zero design rule check (DRC) violations and zero layout-versus-schematic (LVS) mismatches. DRC checks the geometry against fabrication rules; LVS checks that the layout matches the circuit it is meant to implement.
- A professional GitHub portfolio with your source files, results, and instructions someone else can follow.
- An academic technical report written in LaTeX that explains your design choices and shows how you verified the results.

## Roadmap

- [ ] [Module 01: Linux Environment, CLI Mastery & Git Workflow (Active)](01-linux-git-starter/README.md)
- [ ] Module 02: Digital Electronics Fundamentals (Locked)
- [ ] Module 03: Hardware Description with Verilog & Simulation (Locked)
- [ ] Module 04: Full-Flow RTL-to-GDSII with LibreLane & KLayout (Locked)
- [ ] Module 05: Capstone Project & Technical Documentation (Locked)

## Git submission workflow

**Never push to `main`.** Always pull the starter material from `main`, do your work on `student/<name>`, and push only your personal branch. A branch is a separate line of work. The commands below use `student/alex` as an example; replace `alex` with the name you and your mentor agreed on. Run these commands from inside your local copy of the repository.

The first time:

```bash
git switch main
git pull --ff-only origin main
git switch -c student/alex
```

When you return for a new lab, run `git status` first. If you have unfinished edits, finish and commit them on your student branch before switching. Update your local `main` and bring the changes into your existing branch:

```bash
git switch main
git pull --ff-only origin main
git switch student/alex
git merge main
```

If Git reports a conflict, stop and ask your mentor. After a lab, run `git status` to see what changed. Use the `git add` command in that lab's README to select what goes into the commit. Then review and submit:

```bash
git diff --cached
git commit -m "Complete Module 01 lab"
git push -u origin student/alex
```

Change the commit message to name the lab you finished. If `git diff --cached` opens a scrollable view, press `q` to close it. Send your mentor your branch name for review.

## Asking for help

Include all three:

1. The exact command you ran. Copy it as written.
2. The full error message, or a screenshot that shows the whole error. Hide passwords, tokens, and other private information before sharing.
3. At least one thing you already tried and what happened.
