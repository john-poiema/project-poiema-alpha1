FROM quay.io/fedora-ostree-desktops/cosmic-atomic:latest

# Copy Project Poiema system configuration files (sysctl, rpm-ostreed.conf)
COPY system_files/ /

# Copy and run build scripts
COPY build_files/ /tmp/build_files/
RUN chmod +x /tmp/build_files/build.sh && /tmp/build_files/build.sh && rm -rf /tmp/build_files

# Validate bootc image layout
RUN bootc container lint
