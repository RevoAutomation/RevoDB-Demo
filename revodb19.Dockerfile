FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates gosu libicu76 liblz4-1 \
       libreadline8t64 libssl3t64 libxml2 libzstd1 zlib1g \
    && rm -rf /var/lib/apt/lists/*
COPY opt/revodb /opt/revodb
COPY docker-entrypoint-initdb.d/10-revodb.sh /docker-entrypoint-initdb.d/10-revodb.sh
COPY usr/local/bin/revodb-entrypoint /usr/local/bin/revodb-entrypoint
COPY EVALUATION-LICENSE.md /opt/revodb/notices/EVALUATION-LICENSE.md
RUN groupadd -r revodb && useradd -r -g revodb -d /var/lib/revodb -s /bin/bash revodb \
    && install -d -m 1777 /var/run/postgresql \
    && install -d -o revodb -g revodb -m 0700 /var/lib/revodb/data \
    && printf '%s\n' /opt/revodb/lib > /etc/ld.so.conf.d/revodb.conf && ldconfig \
    && ln -s /opt/revodb/notices /usr/share/doc/revodb
ENV PATH=/opt/revodb/bin:$PATH PGDATA=/var/lib/revodb/data PG_MAJOR=19 LANG=C.UTF-8 \
    RAPIDORIS_SQL_DIR=/opt/revodb/workflow RAPIDORIS_TIMERS_SQL=/opt/revodb/workflow-timers.sql
VOLUME /var/lib/revodb/data
EXPOSE 5432
STOPSIGNAL SIGINT
ENTRYPOINT ["revodb-entrypoint"]
CMD ["revodb"]
