#!/bin/bash
# Script to capture SSH traffic from clients to server

# Create captures directory
mkdir -p captures

echo "Building and starting containers..."
docker compose up -d --build

echo "Waiting for containers to be ready..."
sleep 10

# Get S1 IP address
S1_IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' c4_s1_ubuntu2210)
echo "S1 (Server) IP: $S1_IP"

echo ""
echo "To capture traffic from each client, run the following commands in separate terminals:"
echo ""
echo "# Capture from C1:"
echo "docker exec c1_ubuntu1610 tcpdump -i eth0 -w /tmp/c1_traffic.pcap host $S1_IP and port 22"
echo ""
echo "# Connect from C1:"
echo "docker exec -it c1_ubuntu1610 ssh prueba@$S1_IP"
echo ""
echo "# Capture from C2:"
echo "docker exec c2_ubuntu1810 tcpdump -i eth0 -w /tmp/c2_traffic.pcap host $S1_IP and port 22"
echo ""
echo "# Connect from C2:"
echo "docker exec -it c2_ubuntu1810 ssh prueba@$S1_IP"
echo ""
echo "# Capture from C3:"
echo "docker exec c3_ubuntu2010 tcpdump -i eth0 -w /tmp/c3_traffic.pcap host $S1_IP and port 22"
echo ""
echo "# Connect from C3:"
echo "docker exec -it c3_ubuntu2010 ssh prueba@$S1_IP"
echo ""
echo "# Capture from C4 (localhost):"
echo "docker exec c4_s1_ubuntu2210 tcpdump -i lo -w /tmp/c4_traffic.pcap port 22"
echo ""
echo "# Connect from C4 to itself:"
echo "docker exec -it c4_s1_ubuntu2210 ssh prueba@localhost"
echo ""
echo "After capturing, copy pcap files with:"
echo "docker cp c1_ubuntu1610:/tmp/c1_traffic.pcap ./captures/"
echo "docker cp c2_ubuntu1810:/tmp/c2_traffic.pcap ./captures/"
echo "docker cp c3_ubuntu2010:/tmp/c3_traffic.pcap ./captures/"
echo "docker cp c4_s1_ubuntu2210:/tmp/c4_traffic.pcap ./captures/"
