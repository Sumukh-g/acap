#!/bin/bash

# Wait for Kafka to be ready
echo "Waiting for Kafka to be ready..."
until kafka-broker-api-versions --bootstrap-server localhost:9092; do
  echo "Kafka is not ready yet. Waiting..."
  sleep 5
done

echo "Kafka is ready. Creating topics..."

# Function to create topic idempotently
create_topic() {
    local topic_name=$1
    local cleanup_policy=$2
    
    echo "Creating topic: $topic_name"
    kafka-topics.sh --create \
        --bootstrap-server localhost:9092 \
        --topic "$topic_name" \
        --partitions 1 \
        --replication-factor 1 \
        --config cleanup.policy="$cleanup_policy" \
        --if-not-exists
}

# Create topics with delete cleanup policy
create_topic "ticks.raw" "delete"
create_topic "signals.short" "delete"
create_topic "signals.long" "delete"
create_topic "orders.out" "delete"
create_topic "fills.executed" "delete"
create_topic "risk.metrics" "delete"

# Create topic with compact cleanup policy
create_topic "lh_snapshot.btc" "compact"

echo "All topics created successfully!" 