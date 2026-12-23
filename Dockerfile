FROM crashvb/base:26.04-202612232130@sha256:25a983526ea33619cb519254963a863c2ed0123c00e072f7b9369f7e14757623
ARG org_opencontainers_image_created=undefined
ARG org_opencontainers_image_revision=undefined
LABEL \
	org.opencontainers.image.authors="Richard Davis <crashvb@gmail.com>" \
	org.opencontainers.image.base.digest="sha256:25a983526ea33619cb519254963a863c2ed0123c00e072f7b9369f7e14757623" \
	org.opencontainers.image.base.name="crashvb/base:26.04-202612232130" \
	org.opencontainers.image.created="${org_opencontainers_image_created}" \
	org.opencontainers.image.description="Image containing tmux." \
	org.opencontainers.image.licenses="Apache-2.0" \
	org.opencontainers.image.source="https://github.com/crashvb/tmux-docker" \
	org.opencontainers.image.revision="${org_opencontainers_image_revision}" \
	org.opencontainers.image.title="crashvb/tmux" \
	org.opencontainers.image.url="https://github.com/crashvb/tmux-docker"

# Install packages, download files ...
ARG PYENV_ROOT=/usr/local/share/python
# hadolint ignore=DL3013
RUN docker-apt git openssh-client python3 python3-venv tmux && \
	python3 -m venv "${PYENV_ROOT}" && \
	"${PYENV_ROOT}/bin/python" -m pip install --no-cache-dir --upgrade pip setuptools && \
	"${PYENV_ROOT}/bin/python" -m pip install --no-cache-dir tmuxp && \
	ln --symbolic "${PYENV_ROOT}/bin/tmuxp" /usr/local/bin/tmuxp && \
	mkdir --parents /root/.tmux /root/.tmuxp && \
	git clone https://github.com/tmux-plugins/tpm /root/.tmux/plugins/tpm

# Configure: python
RUN echo "export PYENV_ROOT=\"${PYENV_ROOT}\"" > /etc/profile.d/pyenv.sh && \
	echo "export PATH=\"\${PATH}:\${PYENV_ROOT}/bin\"" >> /etc/profile.d/pyenv.sh && \
	chmod 0755 /etc/profile.d/pyenv.sh

CMD ["/usr/bin/tmux", "new-session", "-s", "default"]
