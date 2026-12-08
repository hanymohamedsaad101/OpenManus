#!/usr/bin/env bash
# Runs OpenManus once on prompt.txt (no terminal needed) and publishes the answer as answer.md.
set -u
cd "${OPENMANUS_DIR:-$(dirname "$0")}"
git pull --ff-only -q origin main || true
# gpt-oss on Groq only accepts a tool literally named "python"; OpenManus ships "python_execute".
sed -i 's/name: str = "python_execute"/name: str = "python"/' app/tool/python_execute.py 2>/dev/null || true
if [ ! -f prompt.txt ]; then
  echo "no prompt.txt - nothing to do"
  exit 0
fi
if [ -f answer.md ]; then
  echo "answer.md already present - skipping"
  exit 0
fi
python run_prompt.py > run.log 2>&1
status=$?
if [ ! -s answer.md ]; then
  {
    echo "# OpenManus run did not produce an answer (exit code ${status})"
    echo
    echo '```'
    tail -n 60 run.log 2>/dev/null | sed -E 's/gsk_[A-Za-z0-9_]+/REDACTED/g'
    echo '```'
  } > answer.md
fi
git reset -q
git add answer.md
if git diff --cached --quiet; then
  echo "nothing to commit"
  exit 0
fi
git -c user.name="openmanus-runner" -c user.email="openmanus-runner@users.noreply.github.com" commit -q -m "OpenManus answer for prompt.txt"
git push -q origin HEAD:main || echo "push failed"
