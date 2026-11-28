FROM datalearns247/minilake:1.07.24

ARG USERNAME=imnotdanish05-minilake-jupyter

# Rename the built-in UID/GID 1000 user (iceberg) so host bind mounts
# (./notebooks, ./data/metastore) keep matching host UID/GID 1000.
RUN usermod -l "${USERNAME}" -s /bin/bash iceberg \
    && groupmod -n "${USERNAME}" iceberg \
    && mkdir -p /home/iceberg/metastore /home/iceberg/spark-events /opt/spark/logs /opt/spark/work \
    && chown -R "${USERNAME}:${USERNAME}" /home/iceberg /opt/spark/logs /opt/spark/work

USER ${USERNAME}
ENV HOME=/home/iceberg
