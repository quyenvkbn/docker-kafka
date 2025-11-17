FROM confluentinc/cp-kafka:7.8.0

# Lấy cluster ID từ environment runtime (.env sẽ được docker-compose inject)
ARG KAFKA_CLUSTER_ID
ENV KAFKA_CLUSTER_ID=${KAFKA_CLUSTER_ID}

# Khởi tạo cluster ID nếu chưa tồn tại
CMD bash -c '\
  echo "Generating Kafka cluster ID..."; \
  CLUSTER_ID=${KAFKA_CLUSTER_ID}; \
  echo "Formatting Kafka storage with cluster ID: $CLUSTER_ID"; \
  /usr/bin/kafka-storage format -t $CLUSTER_ID -c /etc/kafka/kraft/server.properties; \
exec /etc/confluent/docker/run'

