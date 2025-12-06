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

#  echo "NOTE: You must pre-create SCRAM credentials when formatting a new KRaft cluster, or add them using the kafka-storage tool"; \
#  echo "Bootstrapping SCRAM user quyen..."; \
#    kafka-configs --bootstrap-server kafka:29092 --alter \
#        --add-config "SCRAM-SHA-512=[password=quyen@012]" --entity-type users --entity-name quyen; \