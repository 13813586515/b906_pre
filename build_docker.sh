#!/bin/bash
NAMESPACE="${1:-codebase_b906_app}"
docker build -t "$NAMESPACE" .