#!/bin/bash
# Automated script to capture SSH traffic from all clients

set -e

# Create captures directory
mkdir -p captures

echo "=== Starting Lab5 SSH Traffic Capture ==="

# Get S1 IP address
S1_IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' c4_s1_ubuntu2210)
echo "S1 (Server) IP: $S1_IP"

# Function to capture traffic from a client
capture_client_traffic() {
    local CLIENT=$1
    local CLIENT_NAME=$2
    local INTERFACE=$3
    local TARGET=$4
    
    echo ""
    echo "=== Capturing traffic from $CLIENT_NAME ==="
    
    # Start tcpdump in background
    docker exec -d $CLIENT tcpdump -i $INTERFACE -w /tmp/${CLIENT_NAME}_traffic.pcap "host $TARGET and port 22" 2>/dev/null || true
    
    sleep 2
    
    # Attempt SSH connection (will fail first time due to host key, that's expected)
    echo "Attempting SSH connection from $CLIENT_NAME..."
    docker exec $CLIENT bash -c "echo 'yes' | ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null prueba@$TARGET 'exit' 2>/dev/null" || true
    
    sleep 2
    
    # Stop tcpdump
    docker exec $CLIENT pkill tcpdump 2>/dev/null || true
    
    sleep 1
    
    # Copy capture file
    docker cp $CLIENT:/tmp/${CLIENT_NAME}_traffic.pcap ./captures/ 2>/dev/null || echo "Warning: Could not copy capture from $CLIENT_NAME"
    
    echo "Capture from $CLIENT_NAME completed"
}

# Capture from C1
capture_client_traffic "c1_ubuntu1610" "c1" "eth0" "$S1_IP"

# Capture from C2
capture_client_traffic "c2_ubuntu1810" "c2" "eth0" "$S1_IP"

# Capture from C3
capture_client_traffic "c3_ubuntu2010" "c3" "eth0" "$S1_IP"

# Capture from C4 (localhost)
echo ""
echo "=== Capturing traffic from C4 (localhost) ==="
docker exec -d c4_s1_ubuntu2210 tcpdump -i lo -w /tmp/c4_traffic.pcap "port 22" 2>/dev/null || true
sleep 2
docker exec c4_s1_ubuntu2210 bash -c "echo 'yes' | ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null prueba@localhost 'exit' 2>/dev/null" || true
sleep 2
docker exec c4_s1_ubuntu2210 pkill tcpdump 2>/dev/null || true
sleep 1
docker cp c4_s1_ubuntu2210:/tmp/c4_traffic.pcap ./captures/ 2>/dev/null || echo "Warning: Could not copy capture from C4"
echo "Capture from C4 completed"

echo ""
echo "=== All captures completed ==="
echo "Capture files are in ./captures/"
ls -lh ./captures/
