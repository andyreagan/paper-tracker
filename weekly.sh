#!/bin/bash
# Weekly: record counts, refresh the publications page, commit and push.
# Exits non-zero if papers.toml disagrees with arXiv or OpenAlex, so the
# scheduler flags it; the counts are still committed.
set -u
cd "$(dirname "$0")" || exit 1
page=publications.org

uv run papers.py update
rc=$?

if [ -n "$(git status --porcelain citations.csv)" ]; then
    git commit -qm "Counts $(date +%F)" -- citations.csv && git push -q origin main || exit 1
fi

# Don't sweep hand edits to the page into an automatic commit.
if [ -n "$(git -C ~/brain status --porcelain $page)" ]; then
    echo "~/brain/$page has uncommitted edits, not touching it"
    exit 1
fi
uv run papers.py page ~/brain/$page || exit 1
if [ -n "$(git -C ~/brain status --porcelain $page)" ]; then
    git -C ~/brain commit -qm "Publications: citation counts $(date +%F)" -- $page || exit 1
fi
exit $rc
