#!/bin/bash
# Script to extract SSH versions from all containers

echo "=== SSH Client Versions ==="
echo ""

echo "C1 (Ubuntu 16.10):"
docker exec c1_ubuntu1610 ssh -V 2>&1 || echo "Container not running"
echo ""

echo "C2 (Ubuntu 18.10):"
docker exec c2_ubuntu1810 ssh -V 2>&1 || echo "Container not running"
echo ""

echo "C3 (Ubuntu 20.10):"
docker exec c3_ubuntu2010 ssh -V 2>&1 || echo "Container not running"
echo ""

echo "C4/S1 (Ubuntu 22.10):"
docker exec c4_s1_ubuntu2210 ssh -V 2>&1 || echo "Container not running"
echo ""

echo "=== Server Information ==="
echo ""
echo "S1 IP Address:"
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' c4_s1_ubuntu2210 2>/dev/null || echo "Container not running"
echo ""

echo "S1 SSH Service Status:"
docker exec c4_s1_ubuntu2210 pgrep sshd 2>/dev/null && echo "SSH server is running" || echo "SSH server not running or container not available"
