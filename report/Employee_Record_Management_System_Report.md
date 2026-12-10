# Employee Record Management System (ERMS)

**Mini Project Report — Topic 6 (Python CLI & Git/GitHub Laboratory)**  
**GitHub Repository:** https://github.com/kiran-ap04/employee-record-management-system  
**Release Tag:** `v1.0`  
**Date:** December 10, 2026

---

## Group Members & Roles

| Member | Primary Responsibilities | Git Author Identity |
| :--- | :--- | :--- |
| **Kiran A P (`kiran-ap04`)** | Project architecture, `Employee` data model, GitHub repository setup, PR review/merge, release tagging | `Kiran A P <kiran-ap04@users.noreply.github.com>` |
| **Ananya Rao** | `.gitignore` setup, JSON atomic persistence (`storage.py`), core `EmployeeService` logic, revert verification | `Ananya Rao <ananya.rao@team-erms.local>` |
| **Rohan Kulkarni** | Interactive & scripted CLI (`cli.py`, `main.py`), `feature-banner` rebase fix, `count_employees` cherry-pick | `Rohan Kulkarni <rohan.kulkarni@team-erms.local>` |
| **Priya Nair** | Automated unit test suite (`tests/test_employee_rms.py`), clone & pull sync, upstream banner integration | `Priya Nair <priya.nair@team-erms.local>` |

---

## 1. Problem Statement & Objectives

The **Employee Record Management System (ERMS)** is a command-line application developed in Python 3.12 to manage organizational employee records cleanly and reliably. Per Topic 6 requirements, the system provides:

1. **Add Employee Details**: Register employees with unique Employee ID, Full Name, Department, Designation, Salary, and Email with strict field validation.
2. **Display Records**: Render all records (or department-filtered subsets) in formatted ASCII tables sorted by ID, name, department, or salary.
3. **Search by Employee ID**: Perform case-insensitive lookup of any employee record, showing metadata and full salary revision history.
4. **Update Salary**: Revise an employee's salary with validation, audit trail logging (`SalaryHistoryEntry`), and persistent storage updates.
5. **Version Control & Collaboration**: Demonstrate all 13 Git and GitHub operations in a single shared repository (`https://github.com/kiran-ap04/employee-record-management-system`) with multi-author commits, branches, pull requests, conflict resolution, tagging, inspection, analysis, and safe reverting.

---

## 2. System Architecture & Module Design

```text
employee-record-management-system/
├── .gitignore
├── README.md
├── main.py
├── employee_rms/
│   ├── __init__.py
│   ├── models.py      # Employee & SalaryHistoryEntry dataclasses + regex/numeric validation
│   ├── storage.py     # Atomic JSON persistence (data/employees.json) + audit logger (logs/app.log)
│   ├── service.py     # CRUD, search_by_id, update_salary, department payroll aggregation
│   └── cli.py         # Interactive menu [0-7], ASCII table formatters, --demo mode
└── tests/
    ├── __init__.py
    └── test_employee_rms.py  # 6 automated unit tests covering all core workflows
```

---

## 3. Application Execution & Automated Verification

### 3.1 Scripted End-to-End Demonstration (`--demo`)
![ERMS Demo Part 1](./screenshots/01a_app_demo_part1.png)

![ERMS Demo Part 2](./screenshots/01b_app_demo_part2.png)

### 3.2 Interactive CLI Session
![ERMS Interactive Part 1](./screenshots/02a_app_interactive_part1.png)

![ERMS Interactive Part 2](./screenshots/02b_app_interactive_part2.png)

### 3.3 Automated Unit Test Suite
![Unit Test Results](./screenshots/03_app_tests.png)

---

## 4. Demonstration of Git & GitHub Operations (1–13)

### Operation 1: Repository Initialization
Initialized on `main`, staged initial source files, and created root commit `74c6272` authored by Kiran A P.
![Git Op 1](./screenshots/04_git_op01_init.png)

### Operation 2: `.gitignore` Configuration
Excluded `logs/`, `*.log`, `*.tmp`, `__pycache__/`, and `.env`; verified with `git status --ignored -s`.
![Git Op 2](./screenshots/05_git_op02_gitignore.png)

### Operation 3: Branching and Merging
Committed `storage.py` and `service.py` on `feature-branch` (`1750d33`) and merged into `main` with `--no-ff` (`ed8c583`).
![Git Op 3](./screenshots/06_git_op03_branch_merge.png)

### Operation 4: Stashing
Stashed modified `README.md`, switched to `feature-cli` to build the CLI, returned to `main`, and restored via `git stash pop`.
![Git Op 4](./screenshots/07_git_op04_stash.png)

### Operation 5: Fetch, Rebase, and Conflict Resolution
Fetched upstream updates (`git fetch origin`), ran `git rebase origin/main`, resolved `CONFLICT (content)` in `employee_rms/cli.py`, completed `git rebase --continue`, merged, and pushed.
![Git Op 5](./screenshots/08_git_op05_fetch_rebase.png)

### Operation 6: GitHub Collaboration (Push, Pull Request, Review & Merge)
Pushed `feature-cli` to `https://github.com/kiran-ap04/employee-record-management-system`, opened Pull Request #1 via `gh pr create`, reviewed via `gh pr view` and `gh pr comment`, merged via `gh pr merge --merge`, and pulled locally.
![Git Op 6](./screenshots/09_git_op06_github_pr.png)

### Operation 7: Cloning and Pulling
Cloned `https://github.com/kiran-ap04/employee-record-management-system` into `employee-record-management-system-clone`, committed and pushed `tests/test_employee_rms.py` (`fa92d9e`), and pulled into primary local repository.
![Git Op 7](./screenshots/10_git_op07_clone_pull.png)

### Operation 8: Tagging (`v1.0`)
Created annotated tag `v1.0` and pushed to GitHub (`git push origin v1.0`).
![Git Op 8](./screenshots/11_git_op08_tagging.png)

### Operation 9: Commit History (5 Most Recent Commits)
Displayed five most recent commits with `git log -n 5 --oneline --decorate` and `git log -n 5 --stat`.
![Git Op 9](./screenshots/12_git_op09_history.png)

### Operation 10: Cherry-Pick
Cherry-picked `b122591` (`count_employees`) from `hotfix-validation` onto `main` without merging experimental notes.
![Git Op 10](./screenshots/13_git_op10_cherry_pick.png)

### Operation 11: Commit Inspection (`git show`)
Inspected commits `b122591` and `aea5174` with `git show`.
![Git Op 11](./screenshots/14_git_op11_git_show.png)

### Operation 12: Git Analysis (`log`, `--author`, `shortlog`, `blame`)
Analyzed commit graph, author filtering, `git shortlog -sn --all`, and `git blame -L 1,35 employee_rms/service.py`.
![Git Op 12](./screenshots/15_git_op12_git_analysis.png)

### Operation 13: Reverting Without Deleting History
Reversed failing commit `aea5174` safely via `git revert HEAD --no-edit` (`aea5174`), restoring all 6 passing tests.
![Git Op 13](./screenshots/16_git_op13_revert.png)
