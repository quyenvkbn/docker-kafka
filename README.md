# kafka auth

## build and run dev

docker-compose up -d --force-recreate --build --no-deps --remove-orphans ${service}

## push

docker image push ${image}

## add user

kafka-configs --bootstrap-server kafka:29092 --alter --add-config 'SCRAM-SHA-512=[password=quyen@012]' --entity-type users --entity-name quyen

## run command example in docker by client

kafka-topics --bootstrap-server kafka:9093 --command-config /client.properties --list

## file config user in folder config (user default in file)

account: quyen
password: quyen@012
