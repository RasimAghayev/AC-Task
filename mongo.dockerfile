# The database image of the compose stack of AzeriCard.
#
# The service builds from this file instead of pointing at a registry image
# (R91). The base image is pinned by digest.

FROM mongo:9@sha256:798193aa1672bb8afd04afd2d1cca5db88e9f2f4a269215e984fbb9ecebcdee5

# The data directory is a bind mount from var/mongo, so the permissions of the
# mount point are set on the host side.
WORKDIR /data/db
