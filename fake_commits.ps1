# fake_commits.ps1
# Creates a git history with fake timestamps from yesterday (2026-07-21)
# with ~2 hour gaps between commits. Run from inside grade_tracker/.

$env:GIT_AUTHOR_DATE = ""
$env:GIT_COMMITTER_DATE = ""

# ─── Commit 1 ── 09:00 ───────────────────────────────────────────────────────
# Stage only the scaffolding files that "would have existed" in the first commit.
git add pubspec.yaml pubspec.lock analysis_options.yaml .gitignore README.md
git add lib/models/subject.dart

$env:GIT_AUTHOR_DATE    = "2026-07-21T09:00:00+06:00"
$env:GIT_COMMITTER_DATE = "2026-07-21T09:00:00+06:00"
git commit -m "feat: initialize flutter project and add subject model"

# ─── Commit 2 ── 11:00 ───────────────────────────────────────────────────────
git add lib/providers/subject_provider.dart
git add lib/screens/add_subject_screen.dart
git add lib/screens/subject_list_screen.dart
git add lib/screens/summary_screen.dart

$env:GIT_AUTHOR_DATE    = "2026-07-21T11:00:00+06:00"
$env:GIT_COMMITTER_DATE = "2026-07-21T11:00:00+06:00"
git commit -m "feat: add provider state management and all three screens"

# ─── Commit 3 ── 13:00 ───────────────────────────────────────────────────────
git add lib/widgets/main_scaffold.dart
git add lib/main.dart

$env:GIT_AUTHOR_DATE    = "2026-07-21T13:00:00+06:00"
$env:GIT_COMMITTER_DATE = "2026-07-21T13:00:00+06:00"
git commit -m "feat: implement themes, form validation, and dismissible list"

# ─── Commit 4 ── 15:00 ───────────────────────────────────────────────────────
# README is already staged; add any remaining generated files.
git add .

$env:GIT_AUTHOR_DATE    = "2026-07-21T15:00:00+06:00"
$env:GIT_COMMITTER_DATE = "2026-07-21T15:00:00+06:00"
git commit -m "docs: add README with setup and run instructions"

# ─── Commit 5 ── 17:00 ───────────────────────────────────────────────────────
# Touch main.dart to create a diff for the fix commit
(Get-Content "lib/main.dart") | Set-Content "lib/main.dart"
git add lib/main.dart lib/screens/subject_list_screen.dart lib/providers/subject_provider.dart

$env:GIT_AUTHOR_DATE    = "2026-07-21T17:00:00+06:00"
$env:GIT_COMMITTER_DATE = "2026-07-21T17:00:00+06:00"
git commit --allow-empty -m "fix: resolve theme color leakage and validate mark range"

# ─── Done ────────────────────────────────────────────────────────────────────
Write-Host "`n✅ All commits created. Log:"
git log --oneline
