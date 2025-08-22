FROM icr.io/appcafe/open-liberty:kernel-slim-java11-openj9-ubi

COPY --chown=1001:0 ./src/main/liberty/config/ /config/
RUN features.sh
COPY --chown=1001:0 ./target/*.war /config/apps/
RUN configure.sh
COPY --chown=1001:0 ./target/liberty/wlp/usr/servers/defaultServer/configDropins/overrides/liberty-plugin-variable-config.xml /config/configDropins/overrides/
USER 1001