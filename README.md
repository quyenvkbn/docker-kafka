# TEST kafka auth

## build and run dev

docker-compose up -d --force-recreate --build --no-deps --remove-orphans ${service}

## push

docker image push ${image}

## run command example in docker by client

kafka-topics --bootstrap-server kafka:9092 --command-config /client.properties --list

## file config user in folder config (user default in file)

account: quyen
password: quyen@012


# docker-kafka
