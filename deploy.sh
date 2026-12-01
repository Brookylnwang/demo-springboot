#!/bin/bash
ENV=$1
JAR_NAME=demo-springboot-0.0.1-SNAPSHOT.jar
PORT=8090

# 杀掉旧进程
pid=$(ps -ef | grep $JAR_NAME | grep -v grep | awk '{print $2}')
if [ -n "$pid" ];then
    kill -9 $pid
fi

# 后台启动
nohup java -jar target/$JAR_NAME > app-${ENV}.log 2>&1 &
echo "✅ ${ENV}环境启动，端口 ${PORT}"

