FROM eclipse-temurin:17-jre-alpine
RUN apk add --no-cache curl unzip
ARG MORGANA_SDK_URL=https://github.com/JustinANelson/morgana-engine/releases/download/v0.2.0/morgana-sdk-0.2.0.zip
WORKDIR /opt/morgana
RUN curl -fsSL "$MORGANA_SDK_URL" -o /tmp/sdk.zip \
    && unzip -q /tmp/sdk.zip -d /tmp/sdk \
    && mv /tmp/sdk/morgana-sdk-* /opt/morgana/sdk \
    && chmod +x /opt/morgana/sdk/bin/* \
    && rm -rf /tmp/sdk /tmp/sdk.zip
COPY morgana-farms /opt/morgana/games/morgana-farms
COPY morgana-scrimmage /opt/morgana/games/morgana-scrimmage
COPY project-fragment /opt/morgana/games/project-fragment
COPY entrypoint.sh /opt/morgana/entrypoint.sh
RUN chmod +x /opt/morgana/entrypoint.sh
ENV GAME=morgana-farms
ENV PORT=7002
ENV MORGANA_JAVA_OPTS="-Xmx512m"
EXPOSE 7002
ENTRYPOINT ["/opt/morgana/entrypoint.sh"]
