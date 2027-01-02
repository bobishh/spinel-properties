#!/bin/sh
exec "$AOT" --int-overflow=promote "$@"
