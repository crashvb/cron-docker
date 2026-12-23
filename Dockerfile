FROM crashvb/supervisord:202612232218@sha256:d8f812a2b7e3ff7aa1d7f61448f70da3e92eb20564fc0bcc5169805397f26600
ARG org_opencontainers_image_created=undefined
ARG org_opencontainers_image_revision=undefined
LABEL \
	org.opencontainers.image.authors="Richard Davis <crashvb@gmail.com>" \
	org.opencontainers.image.base.digest="sha256:d8f812a2b7e3ff7aa1d7f61448f70da3e92eb20564fc0bcc5169805397f26600" \
	org.opencontainers.image.base.name="crashvb/supervisord:202612232218" \
	org.opencontainers.image.created="${org_opencontainers_image_created}" \
	org.opencontainers.image.description="Image containing cron." \
	org.opencontainers.image.licenses="Apache-2.0" \
	org.opencontainers.image.source="https://github.com/crashvb/cron-docker" \
	org.opencontainers.image.revision="${org_opencontainers_image_revision}" \
	org.opencontainers.image.title="crashvb/cron" \
	org.opencontainers.image.url="https://github.com/crashvb/cron-docker"

# Install packages, download files ...
RUN docker-apt cron

# Configure: cron
ENV \
	CRON_TRUNCATION_SCHEDULE="0 0 * * 0" \
	CRONTAB_ENVSUBST_TRUNCATE_CRON_LOG="\${CRON_TRUNCATION_SCHEDULE} root >/var/log/cron.log 2>&1"
RUN rm --force /etc/cron.*/*

# Configure: supervisor
COPY supervisord.cron.conf /etc/supervisor/conf.d/cron.conf

# Configure: entrypoint
COPY entrypoint.cron /etc/entrypoint.d/cron

# Configure: healthcheck
COPY healthcheck.cron /etc/healthcheck.d/cron
