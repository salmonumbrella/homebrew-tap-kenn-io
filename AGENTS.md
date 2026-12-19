# Documentation

For a new or edited guide, follow [Kit's OKF profile](https://github.com/kenn-io/kit/blob/main/docs/adopting-docs.md).
Update the generated timestamp when the content changes. Stage new guides so Git
can see them, then run `scripts/check-docs.sh origin/main` from the tap root
with Go 1.21 or newer. README.md and AGENTS.md are exempt. Formula and cask
updates need no Go installation.
