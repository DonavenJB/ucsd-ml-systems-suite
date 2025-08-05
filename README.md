# UCSD ML + Systems — Unified Repo

One repo spanning **CSE 151A**, **CSE 251A**, **CSE 151B**, and **CSE 234**. Clean scaffolding, VS Code settings, reproducible Python env, and course link hubs.

## Layout

```
courses/
├─ cse151a/
│  ├─ 251a-cosched/      # co-scheduled 151A/251A shared lectures
│  └─ intro-ml/          # general intro-ML hub (syllabus, notes, HW stubs)
├─ cse151b/
│  └─ deep-learning/     # DL: MLP/backprop, CNN, RNN, Transformers, GNN
systems/
└─ cse234/               # Data Systems for ML: CUDA, compilers, parallelism, LLM systems
exams/
└─ midterm/              # place midterm PDFs & writeups here
env/                      # requirements.txt (lightweight; pin as needed)
.vscode/                  # settings.json (kept in git)
notes/                    # your notes
scripts/                  # utility scripts
```

## Quickstart

1) **Create a Windows venv (one-time):**
```cmd
py -3 -m venv C:\pyenvs\cse234
C:\pyenvs\cse234\Scripts\python.exe -m pip install -U pip
C:\pyenvs\cse234\Scripts\python.exe -m pip install -r env\requirements.txt
C:\pyenvs\cse234\Scripts\python.exe -m ipykernel install --user --name cse234 --display-name "Python (cse234 venv)"
```

2) **VS Code → Python: Select Interpreter** → `C:\pyenvs\cse234\Scripts\python.exe`  
3) **Notebooks**: select kernel **Python (cse234 venv)**.

## Course hubs (link stubs)

- **CSE 151A — Intro to ML** (Instructor: Jingbo Shang).  
  Topics: kNN, linear/logistic regression, SVM, clustering (k-means, GMM), PCA, ensembles, neural nets intro.  
  Links: `courses/cse151a/intro-ml/README.md` (add external links here).

- **CSE 251A — ML: Learning Algorithms** (co-scheduled with 151A).  
  Same lectures; deeper/optional theory becomes required; harder HW/exam versions.  
  Links: `courses/cse151a/251a-cosched/README.md` (add external links here).

- **CSE 151B — Deep Learning** (Instructor: Qi “Rose” Yu).  
  MLP/backprop & autodiff → CNN → RNN → Transformers → GNN; project & leaderboard workflow.  
  Links: `courses/cse151b/deep-learning/README.md` (add external links here).

- **CSE 234 — Data Systems for ML** (Instructor: Hao Zhang).  
  Autodiff & graphs → CUDA/GPU kernels → compilation & memory opts → parallelism (DP/MP/PP) → LLM training & inference (paged attention, continuous batching, speculative decoding).  
  Links: `systems/cse234/README.md` (add external links here).

## Cross-course “mental map”

- **151A ↔ 251A:** classical ML core (regression/classification, clustering, PCA). 251A goes deeper on theory and derivations.
- **151B:** modern deep learning atop 151A/251A fundamentals (autodiff, backprop, architectures), plus project workflow.
- **234:** systems for scale & speed: kernels, compilers, memory, parallelism, and LLM serving/training pipelines.

Use this repo to iterate across the spectrum: **theory → models → deep nets → scalable systems**.

## Repo hygiene

- Keep `.vscode/settings.json` in version control so the kernel/interpreter is consistent.
- Pin packages in `env/requirements.txt`. If you upgrade, bump versions and note why in the file header.
- Put raw PDFs/handouts in course folders; put your solutions under `notes/` or `exams/` as needed.
- For large data, don’t commit; reference a download script under `scripts/`.

## Handy commands (Windows CMD)

```cmd
:: one-time: set user
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"

:: typical commit
git add -A
git commit -m "Update notes and course links"
git push

:: backdate a commit (author & committer)
set GIT_AUTHOR_DATE=2025-09-17T14:00:00-0700
set GIT_COMMITTER_DATE=2025-09-17T14:00:00-0700
git commit -m "Backdated commit example"
set GIT_AUTHOR_DATE=
set GIT_COMMITTER_DATE=
```
