# Go and Claude Code, for an agent that works on Go repositories.
# Holds no credentials: they are given to the container when it runs.
FROM docker.io/library/golang:1.27.5@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a

# https://downloads.claude.ai/claude-code-releases/stable names the current one.
ARG CLAUDE_CODE_VERSION=2.1.352

# Anthropic's signing key, fingerprint 31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE.
# apt refuses packages that it didn't sign.
ADD --chmod=644 --checksum=sha256:bd70a5e4a268002704024ceba7f8446024114e94f3f0bdd11c23a9e592be81c6 \
    https://downloads.claude.ai/keys/claude-code.asc /etc/apt/keyrings/claude-code.asc

RUN echo "deb [signed-by=/etc/apt/keyrings/claude-code.asc] https://downloads.claude.ai/claude-code/apt/stable stable main" \
        > /etc/apt/sources.list.d/claude-code.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends "claude-code=${CLAUDE_CODE_VERSION}-1" \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 65532 agent \
    && useradd --create-home --uid 65532 --gid 65532 agent

# The version changes only when this file does.
ENV DISABLE_AUTOUPDATER=1 CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1

USER 65532:65532
WORKDIR /home/agent
CMD ["claude"]
