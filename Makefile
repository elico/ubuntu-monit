all:
	echo OK
reload:
	docker-compose exec monit monit reload
up:
	docker-compose up -d
down:
	docker-compose down

set-config-own:
	chown -v root:root monitrc
	chown -v -R root:root configs 

