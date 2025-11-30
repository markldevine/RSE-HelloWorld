FROM scratch

# Copy required system libraries individually (built on factory)
COPY lib64/libc.so.6            /lib64/libc.so.6
COPY lib64/libm.so.6            /lib64/libm.so.6
COPY lib64/libpthread.so.0      /lib64/libpthread.so.0
COPY lib64/librt.so.1           /lib64/librt.so.1
COPY lib64/libdl.so.2           /lib64/libdl.so.2
COPY lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2

# Point runtime to the host-mounted Rakudo/NQP layout
ENV PATH="/var/lib/data/raku/bin:/var/lib/data/raku/share/perl6/site/bin:${PATH}"
ENV LD_LIBRARY_PATH="/lib64:/var/lib/data/raku/lib"

# Tell NQP/Rakudo where their homes are (host mount)
ENV NQP_HOME="/var/lib/data/raku/share/nqp"
ENV RAKUDO_HOME="/var/lib/data/raku"
ENV PERL6_HOME="/var/lib/data/raku/share/perl6"

WORKDIR /app
COPY bin/helloworld.raku /app/helloworld.raku

# Explicitly invoke the ELF loader to run the host 'raku' binary
ENTRYPOINT ["/lib64/ld-linux-x86-64.so.2", "/var/lib/data/raku/bin/raku", "/app/helloworld.raku"]
