# ---------- PocketBase Dockerfile ----------
FROM alpine:3.18

# Install required packages (curl, unzip)
RUN apk add --no-cache curl unzip

# Set PocketBase Version to latest stable
ENV PB_VERSION=0.21.2

# Download PocketBase
RUN curl -L -o /tmp/pb.zip \
    https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
    && unzip /tmp/pb.zip -d /pb \
    && chmod +x /pb/pocketbase

# Create persistent storage folder
RUN mkdir -p /pb/pb_data

# Expose port
EXPOSE 8090

# Start PocketBase
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:8090", "--dir=/pb/pb_data"]
