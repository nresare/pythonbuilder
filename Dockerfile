FROM dhi.io/uv:0.10-debian13-dev AS pre

RUN apt update
RUN apt install -y passwd
RUN groupadd --gid 984 buildkite-agent
RUN useradd --uid 997 --gid 984 --create-home buildkite-agent

FROM dhi.io/python:3.14.3-debian13-dev

COPY --from=pre /etc/passwd /etc/passwd
COPY --from=pre /etc/group /etc/group
COPY --from=pre --chown=buildkite-agent:buildkite-agent /home/buildkite-agent /home/buildkite-agent

COPY --from=pre /usr/local/bin/uv /usr/local/bin/uv
COPY --from=pre /usr/bin/git /usr/bin/git

USER buildkite-agent:buildkite-agent
ENTRYPOINT []
WORKDIR /home/buildkite-agent
CMD ["/bin/bash"]
