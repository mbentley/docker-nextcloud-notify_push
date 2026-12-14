# mbentley/nextcloud-notify_push

## Tags

* `latest` - the most recent release
* `vX.Y` (e.g. `v1.5`) - the latest patch release of a major.minor version
* `vX.Y.Z` (e.g. `v1.5.1`) - a specific release

## Run Example

```bash
docker run -d \
  --name nextcloud-notify_push \
  --restart unless-stopped \
  -e LOG="info" \
  --mount type=bind,source=/nextcloud/config,destination=/nextcloud/config,readonly=true \
  mbentley/nextcloud-notify_push:v1.5 \
    /nextcloud/config/config.php
```

## Build

```bash
docker build -t mbentley/nextcloud-notify_push .
```
