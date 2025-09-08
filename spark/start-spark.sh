#!/bin/bash

# 환경 변수 확인
if [ "$SPARK_MODE" = "master" ]; then
    echo "Starting Spark Master..."
    ./sbin/start-master.sh --host 0.0.0.0 --port 7077 --webui-port 8080
elif [ "$SPARK_MODE" = "worker" ]; then
    echo "Starting Spark Worker..."
    ./sbin/start-worker.sh --webui-port 8081 $SPARK_MASTER_URL
else
    echo "Unknown SPARK_MODE: $SPARK_MODE"
    exit 1
fi

# 프로세스 유지
tail -f /dev/null