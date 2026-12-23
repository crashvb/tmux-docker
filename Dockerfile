FROM crashvb/base:26.04-202612221448@sha256:a5c16f305472bbb959ec35942b025033771c9ff1771fe1ea85e443622ebb10b9
ARG org_opencontainers_image_created=undefined
ARG org_opencontainers_image_revision=undefined
LABEL \
	org.opencontainers.image.authors="Richard Davis <crashvb@gmail.com>" \
	org.opencontainers.image.base.digest="sha256:a5c16f305472bbb959ec35942b025033771c9ff1771fe1ea85e443622ebb10b9" \
	org.opencontainers.image.base.name="crashvb/base:26.04-202612221448" \
	org.opencontainers.image.created="${org_opencontainers_image_created}" \
	org.opencontainers.image.description="Image containing tmux." \
	org.opencontainers.image.licenses="Apache-2.0" \
	org.opencontainers.image.source="https://github.com/crashvb/tmux-docker" \
	org.opencontainers.image.revision="${org_opencontainers_image_revision}" \
	org.opencontainers.image.title="crashvb/tmux" \
	org.opencontainers.image.url="https://github.com/crashvb/tmux-docker"

# Install packages, download files ...
ARG PYTHON_VENV=/usr/local/share/python
# hadolint ignore=DL3013
RUN docker-apt git openssh-client python3 python3-venv tmux && \
	python3 -m venv "${PYTHON_VENV}" && \
	"${PYTHON_VENV}/bin/python" -m pip install --no-cache-dir --upgrade pip setuptools && \
	"${PYTHON_VENV}/bin/python" -m pip install --no-cache-dir tmuxp && \
	ln --symbolic "${PYTHON_VENV}/bin/tmuxp" /usr/local/bin/tmuxp && \
	mkdir --parents /root/.tmux /root/.tmuxp && \
	git clone https://github.com/tmux-plugins/tpm /root/.tmux/plugins/tpm

# Configure: python
RUN echo "export PYTHON_VENV=\"${PYTHON_VENV}\"" > /etc/profile.d/python.sh && \
	echo "export PATH=\"\${PATH}:\${PYTHON_VENV}/bin\"" >> /etc/profile.d/python.sh && \
	chmod 0755 /etc/profile.d/python.sh

CMD ["/usr/bin/tmux", "new-session", "-s", "default"]
