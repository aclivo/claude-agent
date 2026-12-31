# claude-agent

A container image with Go, Git and [Claude Code](https://code.claude.com/docs), for an agent that works on issues in Go repositories. It is only the image: nothing here starts an agent.

- Everything is fixed to an exact version, and Claude Code comes from Anthropic's signed packages.
- It runs as an ordinary user (65532), not root.
- It holds no credentials. Give them to the container when it runs, and never add them here: this repository is public.

## Change it

Open a pull request. GitHub Actions builds the image and checks it, without publishing.

To update Claude Code, change `CLAUDE_CODE_VERSION` in the `Dockerfile`. The current stable version is at https://downloads.claude.ai/claude-code-releases/stable.

## Release

Merge into `main`, then tag it: `git tag v1.2.3 && git push origin v1.2.3`. Within 5 minutes, Tekton builds the tag and pushes image `1.2.3` to the registry inside the cluster. An existing version is never overwritten.
