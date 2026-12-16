# paper-tracker

My papers and their citation counts, as plain text.

- `papers.toml`: one entry per paper, edited by hand. The arXiv id is the key.
- `citations.csv`: total citations per paper (from OpenAlex), one row per paper per run.
- `papers.py`: standard library only, run with `uv`.

```sh
uv run papers.py update           # append today's counts, check the list
uv run papers.py export tex FILE  # CV table; `make papers` in ~/cv-resume runs this
uv run papers.py page FILE        # rewrite the list on my publications page
./weekly.sh                       # all of it, then commit and push (scheduled)
```

`update` compares `papers.toml` with my
[arXiv author page](https://arxiv.org/a/reagan_a_1) and OpenAlex author
A5078987306. If a paper is new, missing, or has a different DOI (usually a
preprint that got published), it prints what differs and exits 1. Counts are
still saved. Fix `papers.toml` by hand and run it again.

OpenAlex matches papers by its own author profile. Counts run lower than Google
Scholar, which has no API.

Comes after [complex-systems-database](https://github.com/andyreagan/complex-systems-database)
(2014) and personal-academic-database (2021).
