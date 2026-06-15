#!/bin/bash
# Kill any stale processes first
pkill -9 shardkv 2>/dev/null
pkill -9 shardkv-coord 2>/dev/null
sleep 0.3

./bin/shardkv --shard 1 --port 7001 --data ./d1 > d1.log 2>&1 &
./bin/shardkv --shard 2 --port 7002 --data ./d2 > d2.log 2>&1 &
./bin/shardkv --shard 3 --port 7003 --data ./d3 > d3.log 2>&1 &
sleep 1   # let shards bind their ports before coord dials

./bin/shardkv-coord --port 6001 \
  --shards 1@localhost:7001,2@localhost:7002,3@localhost:7003 \
  --data ./coord_data > coord.log 2>&1 &

sleep 0.5
echo "All processes started in background"
echo "Client: ./bin/shardkv-cli localhost 6001"
echo "Stop:   pkill -9 shardkv ; pkill -9 shardkv-coord"
