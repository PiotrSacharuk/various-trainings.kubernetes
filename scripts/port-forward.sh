#!/bin/bash
nohup kubectl port-forward -n kube-system svc/traefik 8080:80 > /tmp/port-forward.log 2>&1 &
